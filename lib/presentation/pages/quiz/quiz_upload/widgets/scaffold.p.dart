part of '../quiz_upload_page.dart';

enum _UploadScreen { main, format, difficulty, scope }

class _QuizUploadScaffold extends HookConsumerWidget
    with QuizUploadState, QuizUploadEvent {
  const _QuizUploadScaffold();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final argument = routeArg(ref);
    final form = useUploadState();
    final screen = useState(_UploadScreen.main);
    final request = form.request.value;
    final generation = generationState(ref, request, argument);
    final quizId = generation.quizId;

    return PopScope(
      canPop: screen.value == _UploadScreen.main,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          screen.value = _UploadScreen.main;
        }
      },
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              QuizToolbar(
                onBack: () {
                  if (screen.value == _UploadScreen.main) {
                    onBackTapped(context);
                  } else {
                    screen.value = _UploadScreen.main;
                  }
                },
              ),
              Expanded(
                child: request != null
                    ? _QuizGenerationProgress(
                        key: ObjectKey(request),
                        generation: generation,
                        onRetry: () =>
                            onRetryUpload(context, form, request, generation),
                        onPlay: quizId == null
                            ? null
                            : () => onQuizTapped(context, quizId, argument),
                      )
                    : switch (screen.value) {
                        _UploadScreen.main => _QuizGenerationOptions(
                          form: form,
                          argument: argument,
                          onSelectPdf: () =>
                              unawaited(onSelectPdf(context, form)),
                          onOpen: (value) => screen.value = value,
                          onUpload: () => onUpload(form, argument.source),
                        ),
                        _UploadScreen.format => _QuizFormatSelector(
                          initial: form.format.value,
                          onConfirm: (value) {
                            form.format.value = value;
                            screen.value = _UploadScreen.main;
                          },
                        ),
                        _UploadScreen.difficulty => _QuizDifficultySelector(
                          initial: form.difficulty.value,
                          onConfirm: (value) {
                            form.difficulty.value = value;
                            screen.value = _UploadScreen.main;
                          },
                        ),
                        _UploadScreen.scope => _QuizScopeSelector(
                          pdf: form.selectedPdf.value,
                          pages: form.pages.value,
                          onConfirm: (pages) {
                            form.pages.value = pages;
                            screen.value = _UploadScreen.main;
                          },
                        ),
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
