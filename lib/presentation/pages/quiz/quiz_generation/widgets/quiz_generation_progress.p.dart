part of '../quiz_generation_page.dart';

class _QuizGenerationProgress extends ConsumerWidget
    with QuizGenerationPageState {
  const _QuizGenerationProgress();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final request = activeRequest(ref);
    final generation = generationState(ref);
    if (generation.status == QuizGenerationStatus.done) {
      return _GenerationCompleteScreen(key: ObjectKey(request));
    }
    return _GenerationChecklist(key: ObjectKey(request));
  }
}
