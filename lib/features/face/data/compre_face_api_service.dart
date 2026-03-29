import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:face/core/config/app_env.dart';
import 'package:face/core/utils/logger.dart';
import 'package:face/features/face/models/recognition_match.dart';

class CompreFaceApiService {
  CompreFaceApiService(this._dio);

  final Dio _dio;

  Future<void> ensureSubject(String subjectId) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        '/api/v1/recognition/subjects',
        data: <String, dynamic>{'subject': subjectId},
      );
    } on DioException catch (error, stackTrace) {
      final code = error.response?.statusCode;
      if (code == 409 || code == 400) {
        return;
      }
      appLog(
        'Không tạo được subject trên CompreFace.',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> enrollFace({
    required String subjectId,
    required Uint8List imageBytes,
  }) async {
    try {
      final formData = FormData.fromMap(<String, dynamic>{
        'file': MultipartFile.fromBytes(imageBytes, filename: 'enroll_face.jpg'),
      });

      await _dio.post<Map<String, dynamic>>(
        '/api/v1/recognition/faces',
        queryParameters: <String, dynamic>{'subject': subjectId},
        data: formData,
      );
    } on DioException catch (error, stackTrace) {
      final code = error.response?.statusCode;
      if (code == 400 || code == 409 || code == 201) {
        return;
      }
      appLog(
        'Không đăng ký được face vào subject trên CompreFace.',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<RecognitionMatch?> recognizeFace(Uint8List imageBytes) async {
    final formData = FormData.fromMap(<String, dynamic>{
      'file': MultipartFile.fromBytes(
        imageBytes,
        filename: 'attendance_face.jpg',
      ),
    });

    final response = await _dio.post<Map<String, dynamic>>(
      '/api/v1/recognition/recognize',
      data: formData,
    );

    final payload = response.data;
    if (payload == null) {
      return null;
    }

    final result = payload['result'];
    if (result is! List<dynamic> || result.isEmpty) {
      return null;
    }

    String? bestSubject;
    var bestSimilarity = -1.0;

    for (final dynamic row in result) {
      if (row is! Map<String, dynamic>) {
        continue;
      }
      final subjects = row['subjects'];
      if (subjects is! List<dynamic>) {
        continue;
      }

      for (final dynamic subjectData in subjects) {
        if (subjectData is! Map<String, dynamic>) {
          continue;
        }

        final subjectId = subjectData['subject'];
        final similarityRaw = subjectData['similarity'];

        if (subjectId is! String || similarityRaw is! num) {
          continue;
        }

        final similarity = similarityRaw.toDouble();
        if (similarity > bestSimilarity) {
          bestSimilarity = similarity;
          bestSubject = subjectId;
        }
      }
    }

    if (bestSubject == null || bestSimilarity < AppEnv.minSimilarity) {
      return null;
    }

    return RecognitionMatch(subjectId: bestSubject, similarity: bestSimilarity);
  }
}
