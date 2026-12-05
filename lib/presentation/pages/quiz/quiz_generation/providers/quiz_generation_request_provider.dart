import 'package:iquiz/features/quiz/repositories/entities/quiz_generation_options_entity.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quiz_generation_request_provider.g.dart';

@Riverpod(dependencies: [quizGenerationRouteArg])
class QuizGenerationRequest extends _$QuizGenerationRequest {
  @override
  QuizUploadRequest build() => ref.watch(quizGenerationRouteArgProvider).request;

  void retry(QuizUploadRequest failedRequest, QuizGenerationState generation) {
    if (state != failedRequest) return;
    state = (
      pdf: failedRequest.pdf,
      materialId: generation.materialId,
      resumeJobId: generation.retryJobId,
      // 같은 설정으로 재시도해도 별도의 Provider 구독을 시작한다.
      options: QuizGenerationOptionsEntity(
        format: failedRequest.options.format,
        difficulty: failedRequest.options.difficulty,
      ),
    );
  }
}
