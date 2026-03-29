import 'dart:async';

import 'package:camera/camera.dart';
import 'package:face/core/services/attendance_location_service.dart';
import 'package:face/core/utils/logger.dart';
import 'package:face/features/attendance/models/attendance_scan_state.dart';
import 'package:face/features/attendance/providers/attendance_providers.dart';
import 'package:face/features/attendance/presentation/widgets/attendance_records_list.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:intl/intl.dart';

class AttendanceScreen extends ConsumerStatefulWidget {
  const AttendanceScreen({super.key});

  @override
  ConsumerState<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends ConsumerState<AttendanceScreen> {
  CameraController? _cameraController;
  FaceDetector? _faceDetector;
  Timer? _autoScanTimer;
  bool _isCameraReady = false;
  bool _isCapturing = false;
  String? _cameraError;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  @override
  void dispose() {
    _autoScanTimer?.cancel();
    _faceDetector?.close();
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        setState(() => _cameraError = 'Không có camera trên thiết bị.');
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
                performanceMode: FaceDetectorMode.fast,
                minFaceSize: 0.2,
              ),
            );

      setState(() {
        _cameraController = controller;
        _isCameraReady = true;
      });

      _autoScanTimer = Timer.periodic(
        const Duration(seconds: 4),
        (_) => _autoScanTick(),
      );
    } catch (error, stackTrace) {
      appLog(
        'Không khởi tạo được camera cho màn chấm công.',
        error: error,
        stackTrace: stackTrace,
      );
      if (mounted) {
        setState(() => _cameraError = error.toString());
      }
    }
  }

  Future<void> _autoScanTick() async {
    if (!_isCameraReady || _isCapturing || !mounted) {
      return;
    }

    await _captureAndProcess(isManual: false);
  }

  Future<void> _captureAndProcess({required bool isManual}) async {
    final cameraController = _cameraController;
    if (!_isCameraReady || cameraController == null || _isCapturing) {
      return;
    }

    setState(() => _isCapturing = true);

    try {
      final imageFile = await cameraController.takePicture();

      if (!kIsWeb && !isManual) {
        final hasFace = await _hasFaceInImage(imageFile);
        if (!hasFace) {
          ref
              .read(attendanceScanControllerProvider.notifier)
              .setHint(
                'Chưa phát hiện khuôn mặt trong khung hình.',
                clearMatched: true,
              );
          return;
        }
      }

      final bytes = await imageFile.readAsBytes();
      await ref
          .read(attendanceScanControllerProvider.notifier)
          .processSnapshot(bytes);
    } catch (error, stackTrace) {
      appLog(
        'Không thể capture frame chấm công.',
        error: error,
        stackTrace: stackTrace,
      );
      ref
          .read(attendanceScanControllerProvider.notifier)
          .setHint('Không thể chụp frame từ camera.');
    } finally {
      if (mounted) {
        setState(() => _isCapturing = false);
      }
    }
  }

  Future<bool> _hasFaceInImage(XFile imageFile) async {
    final detector = _faceDetector;
    if (detector == null) {
      return true;
    }

    final inputImage = InputImage.fromFilePath(imageFile.path);
    final faces = await detector.processImage(inputImage);
    return faces.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final scanState = ref.watch(attendanceScanControllerProvider);

    ref.listen<AttendanceScanState>(
      attendanceScanControllerProvider,
      (previous, next) {
        final wasBusy = previous?.isProcessing ?? false;
        if (!wasBusy || next.isProcessing) {
          return;
        }
        if (next.statusMessage ==
            AttendanceLocationService.wrongOfficeLocationMessage) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!context.mounted) {
              return;
            }
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AttendanceLocationService.wrongOfficeLocationMessage),
                behavior: SnackBarBehavior.floating,
                duration: const Duration(seconds: 5),
              ),
            );
          });
        }
      },
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        _buildCameraCard(scanState),
        const SizedBox(height: 12),
        _buildStatusCard(context, scanState),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            Expanded(
              child: FilledButton.icon(
                onPressed: _isCapturing
                    ? null
                    : () => _captureAndProcess(isManual: true),
                icon: const Icon(Icons.camera),
                label: const Text('Quét ngay'),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: () {
                ref.read(attendanceControllerProvider.notifier).clearRecords();
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Xóa log'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Lịch sử chấm công',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        const AttendanceRecordsList(),
      ],
    );
  }

  Widget _buildCameraCard(AttendanceScanState scanState) {
    if (_cameraError != null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text('Lỗi camera: $_cameraError'),
        ),
      );
    }

    if (!_isCameraReady || _cameraController == null) {
      return const Card(
        child: AspectRatio(
          aspectRatio: 1,
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Camera chấm công',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              kIsWeb
                  ? 'Web fallback: quét thủ công không dùng ML Kit.'
                  : 'Auto scan mỗi 4 giây và chỉ gửi ảnh khi ML Kit phát hiện mặt.',
            ),
            const SizedBox(height: 12),
            AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: _buildSquarePreview(_cameraController!),
              ),
            ),
            if (scanState.isProcessing || _isCapturing)
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: LinearProgressIndicator(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSquarePreview(CameraController controller) {
    final previewSize = controller.value.previewSize;
    if (previewSize == null) {
      return CameraPreview(controller);
    }

    return ClipRect(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: previewSize.height,
          height: previewSize.width,
          child: CameraPreview(controller),
        ),
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, AttendanceScanState scanState) {
    final format = DateFormat('HH:mm:ss');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Trạng thái nhận diện',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(scanState.statusMessage ?? 'Đang chờ...'),
            if (scanState.matchedName != null) ...<Widget>[
              const SizedBox(height: 6),
              Text('Nhân sự: ${scanState.matchedName}'),
            ],
            if (scanState.similarity != null)
              Text(
                'Độ tương đồng: '
                '${(scanState.similarity! * 100).toStringAsFixed(2)}%',
              ),
            if (scanState.matchedAt != null)
              Text('Lúc: ${format.format(scanState.matchedAt!)}'),
            if (scanState.errorMessage != null) ...<Widget>[
              const SizedBox(height: 6),
              Text(
                'Lỗi: ${scanState.errorMessage}',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
