import 'package:iquiz/features/quiz/repositories/entities/quiz_generation_options_entity.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload_source.dart';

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
