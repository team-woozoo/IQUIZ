part of '../quiz_upload_page.dart';

const _generationEntranceDuration = Duration(milliseconds: 400);
const _generationIndicatorDuration = Duration(milliseconds: 260);

Widget _animateGenerationEntrance(Widget child, {required bool reduceMotion}) {
  if (reduceMotion) return child;

  return child
      .animate()
      .fadeIn(duration: 300.ms, curve: Curves.easeOut)
      .moveY(
        begin: 10,
        duration: _generationEntranceDuration,
        curve: Curves.easeOutCubic,
      );
}

enum _GenerationStepStatus { loading, done, failed }

class _GenerationStep extends StatelessWidget {
  const _GenerationStep({
    super.key,
    required this.label,
    required this.status,
    this.onCheckSettled,
  });

  final String label;
  final _GenerationStepStatus status;
  final VoidCallback? onCheckSettled;

  void _notifyCheckSettled() {
    final callback = onCheckSettled;
    if (callback != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => callback());
    }
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion) _notifyCheckSettled();

    final title = Text(
      label,
      style: AppTextStyle.medium(
        16,
        22.4,
      ).copyWith(color: AppColor.tertiaryText),
    );
    final indicator = switch (status) {
      _GenerationStepStatus.loading => const _GenerationDots(
        key: ValueKey(_GenerationStepStatus.loading),
      ),
      _GenerationStepStatus.done => SvgPicture.asset(
        'assets/icons/quiz_generation_done.svg',
        key: const ValueKey(_GenerationStepStatus.done),
        semanticsLabel: '완료',
      ),
      _GenerationStepStatus.failed => SvgPicture.asset(
        'assets/icons/quiz_generation_failed.svg',
        key: const ValueKey(_GenerationStepStatus.failed),
        semanticsLabel: '실패',
      ),
    };

    final row = Row(
      children: [
        Expanded(child: title),
        const SizedBox(width: 8),
        SizedBox.square(
          dimension: 24,
          child: reduceMotion
              ? indicator
              : AnimatedSwitcher(
                  duration: _generationIndicatorDuration,
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInQuad,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(
                      scale: animation.drive(Tween(begin: 0.82, end: 1)),
                      child: child,
                    ),
                  ),
                  layoutBuilder: (current, previous) {
                    // 로딩 아이콘이 사라진 프레임에서 체크 전환을 마무리한다.
                    if (previous.isEmpty) _notifyCheckSettled();
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        for (final item in previous)
                          ExcludeSemantics(child: item),
                        ?current,
                      ],
                    );
                  },
                  child: indicator,
                ),
        ),
      ],
    );
    return _animateGenerationEntrance(row, reduceMotion: reduceMotion);
  }
}

class _GenerationDots extends StatelessWidget {
  const _GenerationDots({super.key});

  static final _bounce = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween(
        begin: 0.0,
        end: -3.5,
      ).chain(CurveTween(curve: Curves.easeOutCubic)),
      weight: 130,
    ),
    TweenSequenceItem(
      tween: Tween(
        begin: -3.5,
        end: 0.65,
      ).chain(CurveTween(curve: Curves.easeInOutCubic)),
      weight: 170,
    ),
    TweenSequenceItem(
      tween: Tween(
        begin: 0.65,
        end: 0.0,
      ).chain(CurveTween(curve: Curves.easeOutCubic)),
      weight: 100,
    ),
  ]);

  static const _icons = [
    'assets/icons/quiz_generation_dot_light.svg',
    'assets/icons/quiz_generation_dot_medium.svg',
    'assets/icons/quiz_generation_dot_dark.svg',
  ];

  static double _dotOffset(double progress, int index) {
    // Figma 타임라인의 2초 동안 같은 동작을 900ms 간격으로 두 번 재생
    final elapsed = progress * 2000 - 120 - index * 82;
    final beat = elapsed >= 900 ? elapsed - 900 : elapsed;
    return _bounce.transform((beat / 400).clamp(0.0, 1.0));
  }

  @override
  Widget build(BuildContext context) {
    final animated = !MediaQuery.disableAnimationsOf(context);
    return Semantics(
      label: '진행 중',
      child: SizedBox.square(
        dimension: 24,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 4,
          children: [
            for (final (index, asset) in _icons.indexed)
              if (animated)
                SvgPicture.asset(asset, excludeFromSemantics: true)
                    .animate(
                      delay: _generationEntranceDuration,
                      onPlay: (controller) => controller.repeat(),
                    )
                    .custom(
                      duration: const Duration(seconds: 2),
                      builder: (_, progress, child) => Transform.translate(
                        offset: Offset(0, _dotOffset(progress, index)),
                        child: child,
                      ),
                    )
              else
                SvgPicture.asset(asset, excludeFromSemantics: true),
          ],
        ),
      ),
    );
  }
}
