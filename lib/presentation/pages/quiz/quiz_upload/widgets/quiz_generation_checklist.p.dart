part of '../quiz_upload_page.dart';

const _generationSteps = [
  '요청하신 내용을 확인하고 있어요',
  '주제에 맞는 문제를 구상하고 있어요',
  '정답과 해설을 작성하고 있어요',
  '문제 생성을 마무리하고 있어요',
];

class _GenerationChecklist extends StatelessWidget {
  const _GenerationChecklist({
    required this.completedSteps,
    required this.retryLabel,
    this.onCheckSettled,
    this.error,
    this.onRetry,
  });

  final int completedSteps;
  final VoidCallback? onCheckSettled;
  final String? error;
  final String retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final failed = error != null;
    final checkingStep = onCheckSettled != null;
    final visibleStep = checkingStep ? completedSteps - 1 : completedSteps;
    return _UploadActionLayout(
      action: failed
          ? _GenerationAction(label: retryLabel, onPressed: onRetry)
          : null,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          24 + (failed ? _generationActionHeight : 0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _GenerationTitle(
              animated: !failed && completedSteps < _generationSteps.length,
            ),
            const SizedBox(height: 31),
            for (final (index, label) in _generationSteps.indexed) ...[
              if (index <= visibleStep) ...[
                if (index > 0) const SizedBox(height: 16),
                _GenerationStep(
                  key: ValueKey(index),
                  label: label,
                  status: index < completedSteps
                      ? _GenerationStepStatus.done
                      : failed
                      ? _GenerationStepStatus.failed
                      : _GenerationStepStatus.loading,
                  onCheckSettled: index == visibleStep ? onCheckSettled : null,
                ),
              ],
            ],
            if (error case final String message) ...[
              const SizedBox(height: 2),
              Semantics(
                liveRegion: true,
                child: _animateGenerationEntrance(
                  Text(
                    message,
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
  const _GenerationTitle({required this.animated});

  final bool animated;

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle.semiBold(28, 36.4);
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
      child: animated && !MediaQuery.disableAnimationsOf(context)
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
