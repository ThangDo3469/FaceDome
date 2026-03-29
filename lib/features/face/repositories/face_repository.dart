import 'dart:typed_data';

import 'package:face/features/auth/models/app_user.dart';
import 'package:face/features/face/data/compre_face_api_service.dart';
import 'package:face/features/face/models/recognition_match.dart';

class FaceRepository {
  FaceRepository(this._apiService);

  final CompreFaceApiService _apiService;

  Future<void> enrollUserFace(AppUser user, Uint8List imageBytes) async {
    await _apiService.ensureSubject(user.subjectId);
    await _apiService.enrollFace(
      subjectId: user.subjectId,
      imageBytes: imageBytes,
    );
  }

  Future<RecognitionMatch?> recognize(Uint8List imageBytes) {
    return _apiService.recognizeFace(imageBytes);
  }
}
