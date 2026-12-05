part of '../quiz_upload_page.dart';

class _QuizUploadScaffold extends HookConsumerWidget
    with QuizUploadState, QuizUploadEvent {
  const _QuizUploadScaffold();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final argument = routeArg(ref);
    final form = useUploadState(argument.source);
    final choosingScope = useState(false);
    final scopePdf = choosingScope.value ? form.selectedPdf.value : null;
    final canUpload = form.optionsFor(argument.source) != null;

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
                        pages: form.pages.value,
                        onConfirm: (pages) {
                          form.pages.value = pages;
                          choosingScope.value = false;
                        },
                      )
                    : _QuizGenerationOptions(
                        form: form,
                        argument: argument,
                        onSelectPdf: () => onSelectPdf(context, form),
                        onOpenScope: () => choosingScope.value = true,
                        onUpload: canUpload
                            ? () => unawaited(onUpload(context, form, argument))
                            : null,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
