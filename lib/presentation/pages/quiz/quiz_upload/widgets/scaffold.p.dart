part of '../quiz_upload_page.dart';

class _QuizUploadScaffold extends HookConsumerWidget
    with QuizUploadState, QuizUploadEvent {
  const _QuizUploadScaffold();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = uploadForm(ref);
    final choosingScope = useState(false);
    final scopePdf = choosingScope.value ? form.selectedPdf : null;

    return PopScope(
      canPop: scopePdf == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && choosingScope.value) {
          choosingScope.value = false;
        }
      },
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              QuizToolbar(
                onBack: () {
                  if (choosingScope.value) {
                    choosingScope.value = false;
                  } else {
                    onQuizUploadBackTapped(context);
                  }
                },
              ),
              Expanded(
                child: scopePdf != null
                    ? _QuizScopeSelector(
                        pdf: scopePdf,
                        pages: form.pages,
                        onConfirm: (pages) {
                          onPagesConfirmed(ref, pages);
                          choosingScope.value = false;
                        },
                      )
                    : _QuizGenerationOptions(
                        onOpenScope: () => choosingScope.value = true,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
