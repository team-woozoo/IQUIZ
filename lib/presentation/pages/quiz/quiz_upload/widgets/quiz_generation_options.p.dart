part of '../quiz_upload_page.dart';

extension _QuizUploadSourceLabel on QuizUploadSource {
  String get actionLabel => switch (this) {
    QuizUploadSource.pdf => '업로드',
    QuizUploadSource.material => '문제 생성',
    QuizUploadSource.concept => '약점 문제 5개 생성',
  };

  String get sectionTitle => switch (this) {
    QuizUploadSource.pdf => '파일 업로드',
    QuizUploadSource.material => '학습 자료',
    QuizUploadSource.concept => '복습할 개념',
  };
}

class _QuizGenerationOptions extends StatelessWidget {
  const _QuizGenerationOptions({
    required this.form,
    required this.argument,
    required this.onSelectPdf,
    required this.onOpen,
    required this.onUpload,
  });
  final QuizUploadFormState form;
  final QuizUploadRouteArg argument;
  final VoidCallback onSelectPdf;
  final ValueChanged<_UploadScreen> onOpen;
  final VoidCallback onUpload;

  @override
  Widget build(BuildContext context) {
    final source = argument.source;
    final canChooseFile = source == QuizUploadSource.pdf;
    final isConcept = source == QuizUploadSource.concept;
    final selectingFile = form.selectingFile.value;
    final pdf = form.selectedPdf.value;
    final hasSource = !canChooseFile || pdf != null;
    final difficulty = form.difficulty.value;
    final format = form.format.value;
    final pages = form.pages.value;
    return _UploadActionLayout(
      action: _UploadBottomAction(
        label: source.actionLabel,
        onPressed: hasSource && !selectingFile ? onUpload : null,
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          top: 10,
          bottom: BaseBottomNavigationBar.overlayHeight + 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _QuizGenerationHeader(
              title: isConcept ? '약점 문제 생성' : '문제 생성',
              subtitle: isConcept ? '선택한 개념으로 문제 5개를 만들어요' : '맞춤 문제를 생성해보세요',
            ),
            const SizedBox(height: 31),
            _SettingsSectionTitle(source.sectionTitle),
            const SizedBox(height: 12),
            _UploadSettingRow(
              key: const ValueKey('upload_file'),
              title: _sourceTitle(source, pdf),
              subtitle: switch (source) {
                QuizUploadSource.concept => '이 개념이 나온 페이지로 문제를 생성해요',
                QuizUploadSource.material => '현재 자료로 문제를 생성해요',
                QuizUploadSource.pdf =>
                  pdf == null ? '파일을 업로드해주세요' : _selectedDate(pdf.selectedAt),
              },
              showPdfIcon: !isConcept,
              showChevron: canChooseFile,
              onTap: canChooseFile && !selectingFile ? onSelectPdf : null,
            ),
            const SizedBox(height: 31),
            const _SettingsSectionTitle('문제 설정'),
            const SizedBox(height: 12),
            _UploadSettingRow(
              key: const ValueKey('upload_format'),
              title: '문제 유형',
              subtitle: _optionLabel(
                format.uploadLabel,
                isDefault: format == QuizUploadState.defaultFormat,
              ),
              onTap: selectingFile ? null : () => onOpen(_UploadScreen.format),
            ),
            _UploadSettingRow(
              key: const ValueKey('upload_difficulty'),
              title: '난이도',
              subtitle: _optionLabel(
                difficulty.uploadLabel,
                isDefault: difficulty == QuizUploadState.defaultDifficulty,
              ),
              onTap: selectingFile
                  ? null
                  : () => onOpen(_UploadScreen.difficulty),
            ),
            if (canChooseFile)
              _UploadSettingRow(
                key: const ValueKey('upload_count'),
                title: '문제 수',
                subtitle: [
                  '${QuizUploadState.defaultQuestionCount}개 (기본값)',
                  if (pages != null) '${pages.length}페이지 선택',
                ].join(' · '),
                onTap: selectingFile ? null : () => onOpen(_UploadScreen.scope),
              ),
          ],
        ),
      ),
    );
  }

  String _sourceTitle(QuizUploadSource source, SelectedQuizPdf? pdf) =>
      switch (source) {
        QuizUploadSource.concept => argument.conceptName ?? '약한 개념',
        QuizUploadSource.material => argument.materialTitle ?? '학습 자료',
        QuizUploadSource.pdf => switch ((form.selectingFile.value, pdf)) {
          (true, _) => 'PDF 선택 중...',
          (_, final file?) => _pdfTitle(file.fileName),
          _ => '파일을 업로드해주세요',
        },
      };

  String _pdfTitle(String fileName) => fileName.toLowerCase().endsWith('.pdf')
      ? fileName.substring(0, fileName.length - 4)
      : fileName;

  String _optionLabel(String label, {required bool isDefault}) =>
      isDefault ? '$label (기본값)' : label;

  String _selectedDate(DateTime date) {
    final day = DateFormat('M월 d일').format(date);
    final period = date.hour < 12 ? '오전' : '오후';
    final time = DateFormat('h:mm').format(date);
    return '$day $period $time';
  }
}

class _SettingsSectionTitle extends StatelessWidget {
  const _SettingsSectionTitle(this.title);
  final String title;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Text(title, style: AppTextStyle.semiBold(18, 25.2)),
  );
}

class _UploadSettingRow extends StatelessWidget {
  const _UploadSettingRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.showPdfIcon = false,
    this.showChevron = true,
  });
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool showPdfIcon;
  final bool showChevron;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColor.white,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            if (showPdfIcon) ...[
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.splashBackground),
                ),
                child: SvgPicture.asset('assets/icons/upload_pdf.svg'),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.medium(16, 22.4),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTextStyle.reqular(
                      14,
                      19.6,
                    ).copyWith(color: AppColor.secondaryText),
                  ),
                ],
              ),
            ),
            if (showChevron) ...[
              const SizedBox(width: 10),
              SvgPicture.asset('assets/icons/upload_chevron.svg'),
            ],
          ],
        ),
      ),
    ),
  );
}
