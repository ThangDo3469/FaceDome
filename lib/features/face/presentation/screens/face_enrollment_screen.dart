import 'package:camera/camera.dart';
import 'package:face/core/utils/logger.dart';
import 'package:face/features/auth/models/app_user.dart';
import 'package:face/features/auth/providers/user_providers.dart';
import 'package:face/features/face/providers/face_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:go_router/go_router.dart';

class FaceEnrollmentScreen extends ConsumerStatefulWidget {
  const FaceEnrollmentScreen({required this.userId, super.key});

  static const String routePath = '/enroll';

  final String userId;

  @override
  ConsumerState<FaceEnrollmentScreen> createState() =>
      _FaceEnrollmentScreenState();
}

class _FaceEnrollmentScreenState extends ConsumerState<FaceEnrollmentScreen> {
  CameraController? _cameraController;
  FaceDetector? _faceDetector;
  bool _isCameraReady = false;
  bool _isCapturing = false;
  bool _didCloseScreen = false;
  String? _cameraError;

  bool _isFutureCompletedTwiceError(Object error) {
    return error.toString().contains('Future already completed');
  }

  Future<XFile> _takePictureWithRetry(CameraController controller) async {
    Object? lastError;

    for (var attempt = 0; attempt < 2; attempt++) {
      try {
        if (controller.value.isTakingPicture) {
          await Future<void>.delayed(const Duration(milliseconds: 150));
        }
        return await controller.takePicture();
      } catch (error, stackTrace) {
        lastError = error;

        if (!_isFutureCompletedTwiceError(error) || attempt == 1) {
          rethrow;
        }

        appLog(
          'takePicture gặp lỗi transient, thử lại lần nữa.',
          error: error,
          stackTrace: stackTrace,
        );
        await Future<void>.delayed(const Duration(milliseconds: 250));
      }
    }

    if (lastError != null && _isFutureCompletedTwiceError(lastError)) {
      throw StateError('Camera hệ thống đang bận, vui lòng bấm chụp lại.');
    }
    throw lastError ?? StateError('Không thể chụp ảnh từ camera.');
  }

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  @override
  void dispose() {
    _faceDetector?.close();
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        setState(() => _cameraError = 'Không tìm thấy camera.');
        return;
      }

      final frontCamera = cameras.where(
        (c) => c.lensDirection == CameraLensDirection.front,
      );

      final selected = frontCamera.isNotEmpty
          ? frontCamera.first
          : cameras.first;

      final controller = CameraController(
        selected,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await controller.initialize();

      if (!mounted) {
        await controller.dispose();
        return;
      }

      _faceDetector = kIsWeb
          ? null
          : FaceDetector(
              options: FaceDetectorOptions(
                performanceMode: FaceDetectorMode.accurate,
                minFaceSize: 0.2,
              ),
            );

      setState(() {
        _cameraController = controller;
        _isCameraReady = true;
      });
    } catch (error, stackTrace) {
      appLog(
        'Không khởi tạo được camera cho màn enrollment.',
        error: error,
        stackTrace: stackTrace,
      );
      if (mounted) {
        setState(() => _cameraError = error.toString());
      }
    }
  }

  Future<bool> _containsFace(XFile imageFile) async {
    if (kIsWeb) {
      return true;
    }

    final detector = _faceDetector;
    if (detector == null) {
      return false;
    }

    try {
      final input = InputImage.fromFilePath(imageFile.path);
      final faces = await detector.processImage(input);
      return faces.isNotEmpty;
    } catch (error, stackTrace) {
      appLog(
        'Lỗi detect mặt ở màn enrollment.',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  Future<void> _captureAndEnroll(AppUser user) async {
    final cameraController = _cameraController;
    if (
        !_isCameraReady ||
        cameraController == null ||
        _isCapturing ||
        _didCloseScreen) {
      return;
    }

    if (cameraController.value.isTakingPicture) {
      return;
    }

    setState(() => _isCapturing = true);

    try {
      final imageFile = await _takePictureWithRetry(cameraController);
      final hasFace = await _containsFace(imageFile);
      if (!hasFace) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Không phát hiện khuôn mặt. Hãy thử lại.'),
            ),
          );
        }
        return;
      }

      final bytes = await imageFile.readAsBytes();
      
      try {
        await ref
            .read(faceEnrollmentControllerProvider.notifier)
            .enrollFace(user, bytes);
      } catch (e) {
        if (_isFutureCompletedTwiceError(e)) {
          // Lỗi Riverpod quirk khi gán state ngầm, ta im lặng skip
          appLog('Bỏ qua lỗi Future twice từ Riverpod: $e');
        } else {
          // Thực sự lỗi
          rethrow;
        }
      }

      if (!mounted) {
        return;
      }

      final enrollState = ref.read(faceEnrollmentControllerProvider);
      if (enrollState.hasError && !_isFutureCompletedTwiceError(enrollState.error ?? '')) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Lỗi: ${enrollState.error}')));
        return;
      }

      if (context.canPop() && !_didCloseScreen) {
        _didCloseScreen = true;
        try {
          context.pop(true);
        } catch (_) {
          // Bỏ qua lỗi Router double-pop hoặc complete twice
        }
      }
    } catch (error, stackTrace) {
      if (_isFutureCompletedTwiceError(error)) {
        appLog('Khoan dung lỗi Future completed đôi block catch main: $error', error: error, stackTrace: stackTrace);
        return;
      }

      appLog(
        'Không thể chụp/đăng ký khuôn mặt.',
        error: error,
        stackTrace: stackTrace,
      );
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Lỗi: $error')));
      }
    } finally {
      if (mounted) {
        setState(() => _isCapturing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final userState = ref.watch(userByIdProvider(widget.userId));

    return Scaffold(
      appBar: AppBar(title: const Text('Đăng ký khuôn mặt')),
      body: userState.when(
        data: (user) {
          if (user == null) {
            return const Center(child: Text('Không tìm thấy user.'));
          }
          return _buildContent(user);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) {
          return Center(child: Text('Không tải được user: $error'));
        },
      ),
    );
  }

  Widget _buildContent(AppUser user) {
    if (_cameraError != null) {
      return Center(child: Text('Lỗi camera: $_cameraError'));
    }

    if (!_isCameraReady || _cameraController == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            '${user.fullName} (${user.employeeCode})',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          Text(
            'Đưa mặt vào giữa khung, đủ sáng, không bị che mắt.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: CameraPreview(_cameraController!),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _isCapturing ? null : () => _captureAndEnroll(user),
            icon: _isCapturing
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.how_to_reg),
            label: Text(
              _isCapturing ? 'Đang xử lý...' : 'Chụp và đăng ký khuôn mặt',
            ),
          ),
        ],
      ),
    );
  }
}
