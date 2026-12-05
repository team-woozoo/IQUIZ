import 'package:iquiz/features/quiz/repositories/entities/quiz_generation_options_entity.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload_source.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quiz_generation_route_arg.g.dart';

typedef QuizUploadRequest = ({
  SelectedQuizPdf? pdf,
  int? materialId,
  int? resumeJobId,
  QuizGenerationOptionsEntity options,
});

class QuizGenerationRouteArg {
  const QuizGenerationRouteArg({required this.source, required this.request});

  final QuizUploadRouteArg source;
  final QuizUploadRequest request;
}

@Riverpod(dependencies: [])
QuizGenerationRouteArg quizGenerationRouteArg(Ref ref) {
  throw StateError('QuizGenerationPage에서 생성 인자를 주입해야 합니다.');
}
