part of '../quiz_generation_page.dart';

const _generationSteps = {
  QuizGenerationStatus.uploading: '자료를 업로드하고, 내용을 검토하고 있어요',
  QuizGenerationStatus.requesting: '문제 생성을 서버에 요청하고 있어요',
  QuizGenerationStatus.pending: '서버 상태를 확인하고 있어요',
  QuizGenerationStatus.processing: '문제와 해설을 만들고 있어요',
};

class _GenerationChecklist extends ConsumerWidget
    with QuizGenerationPageState, QuizGenerationEvent {
  const _GenerationChecklist({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final request = activeRequest(ref);
    final generation = generationState(ref);
    final failed = generation.status == QuizGenerationStatus.failed;
    final currentStatus = generation.failedAt ?? generation.status;
    final visibleSteps = _generationSteps.entries.where(
      (step) =>
          step.key.index >= generation.initialStatus.index &&
          step.key.index <= currentStatus.index,
    );
    return QuizUploadActionLayout(
      action: failed
          ? QuizUploadAction(
              label: generation.retryLabel,
              onPressed: () => onRetryTapped(ref, request, generation),
            )
          : null,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          // 본문 끝 여백 24를 두고, 실패 시 재시도 바 높이와 바 아래 여백 14를 더한다.
          failed
              ? 52 + (AppSize.bottomInsetOf(context) + 10) * 2 + 14 + 24
              : 24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _GenerationTitle(errorTitle: failed ? generation.title : null),
            const SizedBox(height: 31),
            Column(
              spacing: 16,
              children: [
                for (final step in visibleSteps)
                  _GenerationStep(
                    key: ValueKey(step.key),
                    label: step.value,
                    status: step.key != currentStatus
                        ? _GenerationStepStatus.done
                        : failed
                        ? _GenerationStepStatus.failed
                        : _GenerationStepStatus.loading,
                  ),
              ],
            ),
            if (failed) ...[
              const SizedBox(height: 2),
              Semantics(
                liveRegion: true,
                child: _animateGenerationEntrance(
                  Text(
                    generation.message,
                    style: AppTextStyle.reqular(
                      14,
                      20.3,
                    ).copyWith(color: AppColor.secondaryText),
                  ),
                  reduceMotion: MediaQuery.disableAnimationsOf(context),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _GenerationTitle extends StatelessWidget {
  const _GenerationTitle({this.errorTitle});

  final String? errorTitle;

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle.semiBold(28, 36.4);
    if (errorTitle case final String message) {
      return Text(message, style: style);
    }
    final lines = [
      Text('요청하신 문제를', style: style),
      Text('생성하고 있어요', style: style),
    ];
    Widget title([double? playhead]) => Column(
      key: const ValueKey('quiz_generation_title'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, line) in lines.indexed)
          if (playhead != null && playhead >= index && playhead < index + 1)
            _shimmerLine(line, playhead - index)
          else
            line,
      ],
    );
    return Align(
      alignment: Alignment.centerLeft,
      child: !MediaQuery.disableAnimationsOf(context)
          ? Animate(
              key: const ValueKey('quiz_generation_title_gradient'),
              onPlay: (controller) => controller.repeat(),
            ).custom(
              duration: Duration(seconds: lines.length),
              end: lines.length.toDouble(),
              builder: (_, playhead, _) => title(playhead),
            )
          : title(),
    );
  }

  Widget _shimmerLine(Widget line, double progress) {
    const halfWidth = 0.9;
    const travel = 1 + halfWidth;
    final center = (Curves.easeInOutSine.transform(progress) * 2 - 1) * travel;
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => LinearGradient(
        begin: Alignment(center - halfWidth, 0),
        end: Alignment(center + halfWidth, 0),
        colors: const [AppColor.dark, Color(0xFFC3C3C3), AppColor.dark],
      ).createShader(bounds),
      child: line,
    );
  }
}
