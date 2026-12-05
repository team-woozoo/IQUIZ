part of '../quiz_play_page.dart';

class _QuizCognitiveBadge extends StatelessWidget {
  const _QuizCognitiveBadge({required this.type, required this.correct});

  final CognitiveType type;
  final bool? correct;

  @override
  Widget build(BuildContext context) {
    final label = switch (type) {
      .remember => '암기 문제',
      .understand => '이해 문제',
      .apply => '응용 문제',
      .analyze => '비교 문제',
      .evaluate => '판단 문제',
    };
    final (color, suffix) = switch (correct) {
      null => (AppColor.tertiaryText, '_pending'),
      true => (AppColor.success, ''),
      false => (AppColor.danger, '_wrong'),
    };
    final hasStateIcons = type == .remember || type == .understand;
    final asset =
        'assets/icons/quiz_cognitive_${type.name}'
        '${hasStateIcons ? suffix : ''}.svg';
    final badge = Container(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color.withValues(alpha: 0.04)),
        borderRadius: BorderRadius.circular(100),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          SizedBox.square(
            dimension: 16,
            child: SvgPicture.asset(
              asset,
              excludeFromSemantics: true,
              colorFilter: hasStateIcons || correct == true
                  ? null
                  : ColorFilter.mode(color, BlendMode.srcIn),
            ),
          ),
          Text(label, style: AppTextStyle.btn4.copyWith(color: color)),
        ],
      ),
    );
    if (MediaQuery.disableAnimationsOf(context)) return badge;

    final target = correct == null ? 0.0 : 1.0;
    return badge
        .animate(
          target: target,
          onInit: (controller) => controller.value = target,
        )
        .tint(
          color: AppColor.tertiaryText,
          begin: 1,
          end: 0,
          duration: 600.ms,
          curve: Curves.easeOutCubic,
        );
  }
}
