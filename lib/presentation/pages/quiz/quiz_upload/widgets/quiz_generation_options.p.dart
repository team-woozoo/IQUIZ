part of '../quiz_upload_page.dart';

const _formatTitle = '문제 유형 선택';
const _formatDescription = '유형에 맞는 문제를 생성해보세요';
const _difficultyTitle = '문제 난이도 선택';
const _difficultyDescription = '기본 개념을 복습하거나, 응용 문제에 도전해 보세요.';
const _questionCountTitle = '문제 수 선택';
const _questionCountDescription = '복습할 범위와 풀고 싶은 문제 수를 정해요.';

enum _PdfAction { replace, choosePages }

class _QuizGenerationOptions extends ConsumerWidget
    with QuizUploadState, QuizUploadEvent {
  const _QuizGenerationOptions({required this.onOpenScope});

  final VoidCallback onOpenScope;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final argument = routeArg(ref);
    final form = uploadForm(ref);
    final source = argument.source;
    final isPdf = source == QuizUploadSource.pdf;
    final isConcept = source == QuizUploadSource.concept;
    final selecting = form.selectingFile;
    final pdf = form.selectedPdf;
    final format = form.format;
    final difficulty = form.difficulty;
    final count = form.questionCount;
    final options = uploadOptions(ref);
    return QuizUploadActionLayout(
      action: QuizUploadAction(
        label: switch (source) {
          QuizUploadSource.pdf => '업로드',
          QuizUploadSource.material => '문제 생성',
          QuizUploadSource.concept => '약점 문제 5개 생성',
        },
        onPressed: options == null
            ? null
            : () => unawaited(onUpload(ref, options)),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          top: 16,
          // 설정 항목이 버튼에 가리지 않도록 하단 바 높이와 바 아래 여백 14를 확보한다.
          bottom: 52 + (AppSize.bottomInsetOf(context) + 10) * 2 + 14,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _QuizGenerationHeader(
              title: isConcept ? '약점 문제 생성' : '문제 생성',
              subtitle: isConcept ? '선택한 개념으로 문제 5개를 만들어요' : '맞춤 문제를 생성해보세요',
            ),
            const SizedBox(height: 15),
            _UploadSettingRow(
              key: const ValueKey('upload_file'),
              title: switch (source) {
                QuizUploadSource.pdf => '자료 업로드',
                QuizUploadSource.material => '학습 자료',
                QuizUploadSource.concept => '복습할 개념',
              },
              subtitle: switch (source) {
                QuizUploadSource.pdf =>
                  selecting
                      ? 'PDF 선택 중...'
                      : pdf?.fileName ?? '원하시는 자료를 업로드해주세요',
                QuizUploadSource.material => argument.materialTitle ?? '학습 자료',
                QuizUploadSource.concept => argument.conceptName ?? '약한 개념',
              },
              icon: 'upload_source',
              iconColor: const Color(0xFFE1615A),
              configured: !isPdf || pdf != null,
              onTap: isPdf && !selecting
                  ? () => _selectPdf(context, ref, pdf)
                  : null,
            ),
            _UploadSettingRow(
              key: const ValueKey('upload_format'),
              title: _formatTitle,
              subtitle: format == QuizFormat.ox
                  ? 'OX퀴즈'
                  : format?.uploadLabel ?? _formatDescription,
              icon: 'upload_format',
              iconColor: const Color(0xFF5A9BE1),
              configured: format != null,
              onTap: selecting ? null : () => _selectFormat(context, ref, format),
            ),
            _UploadSettingRow(
              key: const ValueKey('upload_difficulty'),
              title: _difficultyTitle,
              subtitle: difficulty?.uploadLabel ?? _difficultyDescription,
              icon: 'upload_difficulty',
              iconColor: const Color(0xFFE1B65A),
              configured: difficulty != null,
              onTap: selecting
                  ? null
                  : () => _selectDifficulty(context, ref, difficulty),
            ),
            if (isPdf)
              _UploadSettingRow(
                key: const ValueKey('upload_count'),
                title: _questionCountTitle,
                subtitle: count?.toString() ?? _questionCountDescription,
                icon: 'upload_count',
                iconColor: const Color(0xFFA0E15A),
                configured: count != null,
                onTap: selecting
                    ? null
                    : () => _selectQuestionCount(context, ref, count),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectPdf(
    BuildContext context,
    WidgetRef ref,
    SelectedQuizPdf? pdf,
  ) async {
    final action = pdf == null
        ? _PdfAction.replace
        : await AppModalBottomSheet.show<_PdfAction>(
            context,
            (sheetContext) => AppModalBottomSheet(
              title: '업로드한 자료',
              subtitle: pdf.fileName,
              actions: const AppModalBottomSheetActions(),
              child: Column(
                children: [
                  ListTile(
                    title: const Text('자료 변경'),
                    onTap: () =>
                        Navigator.of(sheetContext).pop(_PdfAction.replace),
                  ),
                  ListTile(
                    title: const Text('출제 범위 선택'),
                    onTap: () =>
                        Navigator.of(sheetContext).pop(_PdfAction.choosePages),
                  ),
                ],
              ),
            ),
          );

    if (!context.mounted) return;
    switch (action) {
      case _PdfAction.replace:
        await onSelectPdf(ref);
      case _PdfAction.choosePages:
        onOpenScope();
      case null:
        break;
    }
  }

  Future<void> _selectFormat(
    BuildContext context,
    WidgetRef ref,
    QuizFormat? initial,
  ) async {
    final result = await AppModalBottomSheet.show<QuizFormat>(
      context,
      (_) => _QuizOptionSelector<QuizFormat>(
        title: _formatTitle,
        subtitle: _formatDescription,
        initial: initial,
        values: QuizFormat.values,
        labelOf: (format) => format.uploadLabel,
        descriptionOf: (format) => format.description,
        unavailable: const [
          _UploadChoice(title: '빈칸 채우기', description: '빈칸에 들어갈 단어나 표현을 써요.'),
          _UploadChoice(title: '서술형', description: '질문에 대한 답을 문장으로 써요.'),
        ],
      ),
    );
    if (context.mounted && result != null) onFormatSelected(ref, result);
  }

  Future<void> _selectDifficulty(
    BuildContext context,
    WidgetRef ref,
    QuizDifficulty? initial,
  ) async {
    final result = await AppModalBottomSheet.show<QuizDifficulty>(
      context,
      (_) => _QuizOptionSelector<QuizDifficulty>(
        title: _difficultyTitle,
        subtitle: _difficultyDescription,
        initial: initial,
        values: QuizDifficulty.values,
        labelOf: (difficulty) => difficulty.uploadLabel,
        descriptionOf: (difficulty) => difficulty.description,
      ),
    );
    if (context.mounted && result != null) onDifficultySelected(ref, result);
  }

  Future<void> _selectQuestionCount(
    BuildContext context,
    WidgetRef ref,
    int? initial,
  ) async {
    final result = await AppModalBottomSheet.show<int>(
      context,
      (_) => _QuizQuestionCountSelector(initial: initial),
    );
    if (context.mounted && result != null) {
      onQuestionCountSelected(ref, result);
    }
  }
}

class _UploadSettingRow extends StatelessWidget {
  const _UploadSettingRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.configured,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String icon;
  final Color iconColor;
  final bool configured;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColor.divider)),
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 9),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyle.medium(18, 25.2).copyWith(
                        color: configured
                            ? AppColor.dark
                            : AppColor.secondaryText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.reqular(16, 22.4).copyWith(
                        color: configured
                            ? AppColor.secondaryText
                            : AppColor.disabledText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: configured ? iconColor : const Color(0xFFEAEAEF),
                ),
                child: SizedBox.square(
                  dimension: 36,
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/$icon.svg',
                      excludeFromSemantics: true,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
