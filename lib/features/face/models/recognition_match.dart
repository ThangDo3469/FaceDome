import 'package:freezed_annotation/freezed_annotation.dart';

part 'recognition_match.freezed.dart';
part 'recognition_match.g.dart';

@freezed
class RecognitionMatch with _$RecognitionMatch {
  const factory RecognitionMatch({
    required String subjectId,
    required double similarity,
  }) = _RecognitionMatch;

  factory RecognitionMatch.fromJson(Map<String, dynamic> json) =>
      _$RecognitionMatchFromJson(json);
}
