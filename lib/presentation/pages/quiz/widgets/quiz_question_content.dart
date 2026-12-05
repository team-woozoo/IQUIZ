import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_option_entity.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_question_entity.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_format.enum.dart';
import 'package:sprung/sprung.dart';

part 'quiz_option.p.dart';

/// 일반 퀴즈와 오답 한 문제 복습에서 함께 사용하는 문제·보기 UI
class QuizQuestionContent extends StatelessWidget {
  const QuizQuestionContent({
    super.key,
    required this.question,
    required this.format,
    required this.selected,
    required this.checked,
    required this.onSelect,
  }) : _playLayout = false,
       conceptTrailing = null;

  const QuizQuestionContent.play({
    super.key,
    required this.question,
    required this.format,
    required this.selected,
    required this.checked,
    required this.onSelect,
    this.conceptTrailing,
  }) : _playLayout = true;

  final QuizQuestionEntity question;
  final QuizFormat format;
  final int? selected;
  final bool checked;
  final ValueChanged<int> onSelect;
  final Widget? conceptTrailing;
  final bool _playLayout;

  @override
  Widget build(BuildContext context) {
    final isOx = format == QuizFormat.ox;
    final trailing = conceptTrailing;
    final concept = question.conceptName.trim().isEmpty
        ? null
        : Text(
            question.conceptName,
            style:
                (trailing == null
                        ? AppTextStyle.reqular(
                            _playLayout ? 14 : 15,
                            _playLayout ? 20.3 : 21.75,
                          )
                        : AppTextStyle.medium(14, 20.3))
                    .copyWith(color: AppColor.secondaryText),
          );
    final options = [
      for (final (index, option) in question.options.indexed)
        _QuizOption(
          number: index + 1,
          option: option,
          selected: selected == option.optionId,
          checked: checked,
          ox: isOx,
          playLayout: _playLayout,
          onTap: () => onSelect(option.optionId),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (trailing != null) ...[
          Row(
            spacing: 12,
            children: [
              Expanded(child: concept ?? const SizedBox.shrink()),
              trailing,
            ],
          ),
          const SizedBox(height: 12),
        ] else if (concept != null) ...[
          concept,
          SizedBox(height: _playLayout ? 10 : 12),
        ],
        Text(
          question.content,
          style: _playLayout
              ? AppTextStyle.medium(18, 25.2)
              : AppTextStyle.medium(20, 28),
        ),
        const SizedBox(height: 31),
        if (isOx)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [for (final option in options) Expanded(child: option)],
          )
        else
          for (final (index, option) in options.indexed) ...[
            if (index != 0) const SizedBox(height: 12),
            option,
          ],
      ],
    );
  }
}
