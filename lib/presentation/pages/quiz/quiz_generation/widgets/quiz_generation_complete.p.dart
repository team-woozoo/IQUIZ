part of '../quiz_generation_page.dart';

class _GenerationCompleteScreen extends ConsumerWidget
    with QuizGenerationPageState, QuizGenerationEvent {
  const _GenerationCompleteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizId = generationState(ref).quizId;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return QuizUploadActionLayout(
      action: QuizUploadAction(
        label: '문제 풀기',
        onPressed: quizId == null ? null : () => onPlayTapped(ref, quizId),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          // 완료 화면의 본문 끝 여백 24에 하단 바 높이와 바 아래 여백 14를 더한다.
          52 + (AppSize.bottomInsetOf(context) + 10) * 2 + 14 + 24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              liveRegion: true,
              header: true,
              child: Text('문제를 생성했어요!', style: AppTextStyle.semiBold(28, 36.4)),
            ),
            const SizedBox(height: 4),
            Text(
              '나만의 문제를 지금 바로 풀어보세요',
              style: AppTextStyle.reqular(
                15,
                21.75,
              ).copyWith(color: AppColor.secondaryText),
            ),
            const SizedBox(height: 74),
            Center(
              child: ExcludeSemantics(
                child: Lottie.asset(
                  'assets/lottie/quiz_generation_complete.json',
                  // 270px 원본의 양옆에 축하 조각이 움직일 여백을 포함한다.
                  width: 294,
                  height: 270,
                  fit: BoxFit.contain,
                  controller: reduceMotion
                      ? const AlwaysStoppedAnimation(1.0)
                      : null,
                  repeat: false,
                  filterQuality: FilterQuality.high,
                  options: LottieOptions(enableApplyingOpacityToLayers: true),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
