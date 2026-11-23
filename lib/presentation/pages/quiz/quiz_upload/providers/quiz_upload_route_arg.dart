import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quiz_upload_route_arg.g.dart';

typedef QuizUploadRouteArg = ({
  int? materialId,
  String? materialTitle,
  int? conceptId,
  String? conceptName,
});

enum QuizUploadSource { pdf, material, concept }

extension QuizUploadRouteArgExtension on QuizUploadRouteArg {
  QuizUploadSource get source => switch ((conceptId, materialId)) {
    (int(), _) => QuizUploadSource.concept,
    (_, int()) => QuizUploadSource.material,
    _ => QuizUploadSource.pdf,
  };

  String? get title => conceptName ?? materialTitle;
}

@Riverpod(dependencies: [])
QuizUploadRouteArg quizUploadRouteArg(Ref ref) {
  throw StateError('QuizUploadPage에서 생성 대상을 주입해야 합니다.');
}
