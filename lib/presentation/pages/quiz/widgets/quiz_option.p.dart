part of 'quiz_question_content.dart';

enum _QuizOptionResult {
  unanswered,
  correct(
    background: AppColor.quizCorrectBackground,
    accent: AppColor.success,
    semanticsLabel: '정답',
    feedbackIcon: 'assets/icons/quiz_correct.svg',
    playFeedbackIcon: 'assets/icons/quiz_play_correct.svg',
  ),
  wrong(
    background: AppColor.quizWrongBackground,
    accent: AppColor.danger,
    semanticsLabel: '선택한 오답',
    feedbackIcon: 'assets/icons/quiz_wrong.svg',
    playFeedbackIcon: 'assets/icons/quiz_play_wrong.svg',
  ),
  muted;

  const _QuizOptionResult({
    this.background = AppColor.surfaceSubtle,
    this.accent = AppColor.optionNumber,
    this.semanticsLabel,
    this.feedbackIcon,
    this.playFeedbackIcon,
  });

  final Color background;
  final Color accent;
  final String? semanticsLabel;
  final String? feedbackIcon;
  final String? playFeedbackIcon;
}

class _QuizOption extends StatelessWidget {
  const _QuizOption({
    required this.number,
    required this.option,
    required this.selected,
    required this.checked,
    required this.onTap,
    required this.ox,
    required this.playLayout,
  });
  final int number;
  final QuizOptionEntity option;
  final bool selected;
  final bool checked;
  final VoidCallback onTap;
  final bool ox;
  final bool playLayout;

  bool get _isO => switch (option.content.trim().toUpperCase()) {
    'O' || 'TRUE' || '맞아요' || '예' || '참' => true,
    'X' || 'FALSE' || '아니에요' || '아니오' || '거짓' => false,
    _ => number == 1,
  };

  @override
  Widget build(BuildContext context) {
    final result = switch ((checked, option.isCorrect, selected)) {
      (false, _, _) => _QuizOptionResult.unanswered,
      (_, true, _) => _QuizOptionResult.correct,
      (_, _, true) => _QuizOptionResult.wrong,
      _ => _QuizOptionResult.muted,
    };
    final borderColor = switch (result) {
      _QuizOptionResult.correct when selected => AppColor.success,
      _QuizOptionResult.wrong => AppColor.danger,
      _ when ox => result.background,
      _ => null,
    };
    final isO = ox && _isO;
    final resultLabel = result.semanticsLabel;
    final badgeOffset = ox ? -3.0 : -4.0;
    const borderRadius = BorderRadius.all(Radius.circular(12));
    return Semantics(
      selected: selected,
      button: true,
      label: ox
          ? [isO ? 'O, 맞아요' : 'X, 아니에요', ?resultLabel].join(', ')
          : resultLabel,
      child: Material(
        color: result.background,
        borderRadius: borderRadius,
        child: InkWell(
          key: ValueKey('quiz_option_${option.optionId}'),
          onTap: checked ? null : onTap,
          borderRadius: borderRadius,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                constraints: BoxConstraints(minHeight: ox ? 180 : 56),
                foregroundDecoration: borderColor != null
                    ? BoxDecoration(
                        borderRadius: borderRadius,
                        border: Border.all(
                          color: borderColor,
                          strokeAlign: BorderSide.strokeAlignInside,
                        ),
                      )
                    : null,
                padding: playLayout
                    ? ox
                          ? EdgeInsets.zero
                          : const EdgeInsets.all(16)
                    : const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
                child: ox
                    ? _QuizOxIcon(
                        isO: isO,
                        result: result,
                        playLayout: playLayout,
                      )
                    : playLayout
                    ? _buildPlayChoice(result)
                    : _buildReviewChoice(result),
              ),
              if ((playLayout, result.playFeedbackIcon) case (
                true,
                final String asset,
              ))
                PositionedDirectional(
                  top: badgeOffset,
                  end: badgeOffset,
                  child: _PlayFeedbackBadge(asset: asset, color: result.accent),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlayChoice(_QuizOptionResult result) {
    final style = result.playFeedbackIcon == null
        ? AppTextStyle.reqular(15, 21.75)
        : AppTextStyle.medium(15, 21.75);
    return Align(
      alignment: AlignmentDirectional.centerStart,
      heightFactor: 1,
      child: Text(
        option.content,
        style: style.copyWith(
          color: result == _QuizOptionResult.muted
              ? AppColor.disabledText
              : AppColor.dark,
        ),
      ),
    );
  }

  Widget _buildReviewChoice(_QuizOptionResult result) {
    final feedbackAsset = result.feedbackIcon;
    return Row(
      children: [
        Text(
          '$number',
          style: AppTextStyle.semiBold(18, 25.2).copyWith(color: result.accent),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _StableOptionLabel(
            content: option.content,
            emphasized: feedbackAsset != null,
            color: result == _QuizOptionResult.muted
                ? AppColor.disabledText
                : AppColor.dark,
          ),
        ),
        const SizedBox(width: 12),
        SizedBox.square(
          dimension: 24,
          child: feedbackAsset == null
              ? null
              : SvgPicture.asset(feedbackAsset, excludeFromSemantics: true),
        ),
      ],
    );
  }
}

class _PlayFeedbackBadge extends StatelessWidget {
  const _PlayFeedbackBadge({required this.asset, required this.color});

  final String asset;
  final Color color;

  @override
  Widget build(BuildContext context) =>
      SizedBox.square(
        dimension: 24,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColor.white,
              width: 2.0,
              strokeAlign: BorderSide.strokeAlignOutside,
            ),
          ),
          child: Center(
            child: SvgPicture.asset(asset, excludeFromSemantics: true),
          ),
        ),
      ).animate().scaleXY(
        begin: 0.8,
        end: 1,
        duration: 600.ms,
        curve: Sprung.custom(stiffness: 300.0, damping: 12.0),
      );
}

class _QuizOxIcon extends StatelessWidget {
  const _QuizOxIcon({
    required this.isO,
    required this.result,
    required this.playLayout,
  });

  final bool isO;
  final _QuizOptionResult result;
  final bool playLayout;

  @override
  Widget build(BuildContext context) {
    final (asset, color) = switch ((isO, result)) {
      (true, _QuizOptionResult.correct) => ('quiz_o_correct.svg', null),
      (true, _QuizOptionResult.wrong) => ('quiz_o.svg', AppColor.danger),
      (true, _QuizOptionResult.muted) => ('quiz_o.svg', AppColor.disabledText),
      (true, _) when playLayout => ('quiz_play_o.svg', null),
      (true, _) => ('quiz_o.svg', null),
      (false, _QuizOptionResult.correct) => ('quiz_x.svg', AppColor.success),
      (false, _QuizOptionResult.wrong) => ('quiz_x_wrong.svg', null),
      (false, _QuizOptionResult.muted) => ('quiz_x_disabled.svg', null),
      (false, _) when playLayout => ('quiz_play_x.svg', null),
      (false, _) => ('quiz_x.svg', null),
    };
    return Center(
      child: SvgPicture.asset(
        'assets/icons/$asset',
        excludeFromSemantics: true,
        colorFilter: color == null
            ? null
            : ColorFilter.mode(color, BlendMode.srcIn),
      ),
    );
  }
}

class _StableOptionLabel extends StatelessWidget {
  const _StableOptionLabel({
    required this.content,
    required this.emphasized,
    required this.color,
  });
  final String content;
  final bool emphasized;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final defaults = DefaultTextStyle.of(context);
    final regular = defaults.style.merge(AppTextStyle.reqular(18, 25.2));
    final medium = defaults.style.merge(AppTextStyle.medium(18, 25.2));
    return LayoutBuilder(
      builder: (context, constraints) {
        // 두 굵기의 줄바꿈 높이를 모두 확보해 긴 보기·큰 글씨도 잘리지 않음
        var height = 0.0;
        for (final style in [regular, medium]) {
          final painter = TextPainter(
            text: TextSpan(text: content, style: style),
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
            locale: Localizations.maybeLocaleOf(context),
            textHeightBehavior: defaults.textHeightBehavior,
            textWidthBasis: defaults.textWidthBasis,
          )..layout(maxWidth: constraints.maxWidth);
          if (painter.height > height) {
            height = painter.height;
          }
          painter.dispose();
        }
        return SizedBox(
          height: height,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              content,
              style: (emphasized ? medium : regular).copyWith(color: color),
            ),
          ),
        );
      },
    );
  }
}
