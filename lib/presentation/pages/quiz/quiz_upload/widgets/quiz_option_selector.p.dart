part of '../quiz_upload_page.dart';

extension _QuizFormatLabel on QuizFormat {
  String get uploadLabel => switch (this) {
    QuizFormat.multipleChoice => '객관식',
    QuizFormat.ox => 'OX 퀴즈',
  };

  String get description => switch (this) {
    QuizFormat.multipleChoice => '네 개의 보기 중 정답을 골라요',
    QuizFormat.ox => '문장이 맞으면 O, 틀리면 X를 골라요',
  };
}

extension _QuizDifficultyLabel on QuizDifficulty {
  String get uploadLabel => switch (this) {
    QuizDifficulty.easy => '쉬움',
    QuizDifficulty.normal => '보통',
    QuizDifficulty.hard => '어려움',
  };

  String get description => switch (this) {
    QuizDifficulty.easy => '배운 내용의 핵심을 확인해요',
    QuizDifficulty.normal => '배운 개념을 예시나 상황에 적용해요',
    QuizDifficulty.hard => '여러 개념을 연결해 복합적인 문제를 풀어요',
  };
}

class _QuizOptionSelector<T extends Enum> extends HookWidget {
  const _QuizOptionSelector({
    required this.title,
    required this.subtitle,
    required this.initial,
    required this.values,
    required this.labelOf,
    required this.descriptionOf,
    this.unavailable = const [],
  });

  final String title;
  final String subtitle;
  final T? initial;
  final List<T> values;
  final String Function(T) labelOf;
  final String Function(T) descriptionOf;
  final List<Widget> unavailable;

  @override
  Widget build(BuildContext context) {
    final selected = useState(initial);
    final value = selected.value;
    return AppModalBottomSheet(
      title: title,
      subtitle: subtitle,
      actions: AppModalBottomSheetActions(
        confirmLabel: '선택완료',
        onConfirm: value == null
            ? null
            : () => Navigator.of(context).pop(value),
      ),
      child: Column(
        children: [
          for (final option in values)
            _UploadChoice(
              title: labelOf(option),
              description: descriptionOf(option),
              selected: value == option,
              onTap: () => selected.value = option,
            ),
          ...unavailable,
        ],
      ),
    );
  }
}

class _UploadChoice extends StatelessWidget {
  const _UploadChoice({
    required this.title,
    required this.description,
    this.selected = false,
    this.onTap,
  });

  final String title;
  final String description;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    enabled: onTap != null,
    button: true,
    child: InkWell(
      onTap: onTap,
      highlightColor: AppColor.surfaceSubtle,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        title,
                        style: AppTextStyle.medium(18, 25.2).copyWith(
                          color: selected
                              ? AppColor.dark
                              : AppColor.secondaryText,
                        ),
                      ),
                      if (onTap == null)
                        DecoratedBox(
                          decoration: const ShapeDecoration(
                            color: Color(0xFFF6EAFC),
                            shape: StadiumBorder(),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            child: Text(
                              '개발예정',
                              style: AppTextStyle.medium(
                                11,
                                15.95,
                              ).copyWith(color: const Color(0xFFAD36E3)),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: AppTextStyle.reqular(15, 21.75).copyWith(
                      color: selected
                          ? AppColor.secondaryText
                          : AppColor.disabledText,
                    ),
                  ),
                ],
              ),
            ),
            SvgPicture.asset(switch ((selected, onTap)) {
              (true, _) => 'assets/icons/upload_option_selected.svg',
              (_, null) => 'assets/icons/upload_option_disabled.svg',
              _ => 'assets/icons/upload_option_unselected.svg',
            }, excludeFromSemantics: true),
          ],
        ),
      ),
    ),
  );
}
