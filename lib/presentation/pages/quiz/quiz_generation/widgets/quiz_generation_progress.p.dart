part of '../quiz_generation_page.dart';

class _QuizGenerationProgress extends StatelessWidget {
  const _QuizGenerationProgress({
    super.key,
    required this.generation,
    required this.onRetry,
    required this.onPlay,
  });

  final QuizGenerationState generation;
  final VoidCallback onRetry;
  final VoidCallback? onPlay;

  @override
  Widget build(BuildContext context) {
    if (generation.status == QuizGenerationStatus.done) {
      return _GenerationCompleteScreen(onPlay: onPlay);
    }
    return _GenerationChecklist(generation: generation, onRetry: onRetry);
  }
}
