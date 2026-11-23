part of '../quiz_upload_page.dart';

extension _QuizFormatLabel on QuizFormat {
  String get uploadLabel => switch (this) {
    QuizFormat.multipleChoice => '객관식 4지선다',
    QuizFormat.ox => 'OX 퀴즈',
  };

  String get description => switch (this) {
    QuizFormat.multipleChoice => '표준 개념 검증 및 계산형 문항을 생성해요',
    QuizFormat.ox => '핵심 명제 및 오개념 판별 훈련을 해요',
  };
}

extension _QuizDifficultyLabel on QuizDifficulty {
  String get uploadLabel => switch (this) {
    QuizDifficulty.easy => '쉬움',
    QuizDifficulty.normal => '보통',
    QuizDifficulty.hard => '어려움',
  };

  String get description => switch (this) {
    QuizDifficulty.easy => '표준 개념 검증 및 계산형 문항을 생성해요',
    QuizDifficulty.normal => 'Bloom 인지 수준 및 실제 중간, 기말 대학 시험 변형 문제 위주로 출제돼요',
    QuizDifficulty.hard => '핵심 프로토콜 키워드 능동 회상을 해요',
  };
}

class _QuizFormatSelector extends HookWidget {
  const _QuizFormatSelector({required this.initial, required this.onConfirm});
  final QuizFormat initial;
  final ValueChanged<QuizFormat> onConfirm;

  @override
  Widget build(BuildContext context) {
    final selected = useState(initial);
    return _UploadSelectionLayout(
      title: '문제 유형 선택',
      onConfirm: () => onConfirm(selected.value),
      children: [
        for (final format in QuizFormat.values)
          _UploadChoice(
            title: format.uploadLabel,
            description: format.description,
            isDefault: format == QuizUploadState.defaultFormat,
            selected: selected.value == format,
            onTap: () => selected.value = format,
          ),
        const _UploadChoice(
          title: '빈칸 채우기',
          description: '핵심 프로토콜 키워드 능동 회상을 해요',
          selected: false,
          onTap: null,
        ),
      ],
    );
  }
}

class _QuizDifficultySelector extends HookWidget {
  const _QuizDifficultySelector({
    required this.initial,
    required this.onConfirm,
  });
  final QuizDifficulty initial;
  final ValueChanged<QuizDifficulty> onConfirm;

  @override
  Widget build(BuildContext context) {
    final selected = useState(initial);
    return _UploadSelectionLayout(
      title: '문제 난이도 선택',
      onConfirm: () => onConfirm(selected.value),
      children: [
        for (final difficulty in QuizDifficulty.values)
          _UploadChoice(
            title: difficulty.uploadLabel,
            description: difficulty.description,
            isDefault: difficulty == QuizUploadState.defaultDifficulty,
            selected: selected.value == difficulty,
            onTap: () => selected.value = difficulty,
          ),
      ],
    );
  }
}

class _UploadSelectionLayout extends StatelessWidget {
  const _UploadSelectionLayout({
    required this.title,
    required this.children,
    required this.onConfirm,
  });
  final String title;
  final List<Widget> children;
  final VoidCallback onConfirm;
  @override
  Widget build(BuildContext context) => _UploadActionLayout(
    action: _UploadBottomAction(label: '선택 완료', onPressed: onConfirm),
    child: SingleChildScrollView(
      padding: EdgeInsets.only(
        top: 10,
        bottom: BaseBottomNavigationBar.overlayHeight + 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _QuizGenerationHeader(title: title),
          const SizedBox(height: 31),
          ...children,
        ],
      ),
    ),
  );
}

class _UploadChoice extends StatelessWidget {
  const _UploadChoice({
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
    this.isDefault = false,
  });
  final String title;
  final String description;
  final bool selected;
  final VoidCallback? onTap;
  final bool isDefault;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    enabled: onTap != null,
    button: true,
    child: Material(
      color: AppColor.white,
      child: InkWell(
        onTap: onTap,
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
                            color: onTap == null
                                ? AppColor.disabledText
                                : AppColor.dark,
                          ),
                        ),
                        if (isDefault)
                          Text(
                            '기본값',
                            style: AppTextStyle.reqular(
                              14,
                              19.6,
                            ).copyWith(color: AppColor.disabledText),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: AppTextStyle.reqular(14, 20.3).copyWith(
                        color: onTap == null
                            ? AppColor.disabledText
                            : AppColor.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              SvgPicture.asset(
                selected
                    ? 'assets/icons/upload_selected.svg'
                    : 'assets/icons/upload_unselected.svg',
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
