part of '../wrong_answers_page.dart';

class _WrongAnswerList extends HookConsumerWidget
    with WrongAnswersState, WrongAnswersEvent {
  const _WrongAnswerList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final answers = answersAsync(ref);
    final materialId = selectedMaterialId(ref);
    final opening = useState(false);

    return RefreshIndicator(
      color: AppColor.brandColor,
      onRefresh: () => onRefresh(ref),
      child: answers.when(
        skipLoadingOnRefresh: false,
        loading: () => _message(child: const CircularProgressIndicator()),
        error: (error, _) => _message(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                error is CustomException ? error.detail : '오답노트를 불러오지 못했어요.',
                textAlign: TextAlign.center,
                style: AppTextStyle.medium(
                  16,
                  22.4,
                ).copyWith(color: AppColor.secondaryText),
              ),
              TextButton(
                onPressed: () => onRetry(ref),
                child: const Text('다시 시도'),
              ),
            ],
          ),
        ),
        data: (items) {
          final visible = answersForMaterial(items, materialId);
          if (visible.isEmpty) {
            return _message(
              child: Text(
                '학습 데이터가 더 필요해요',
                style: AppTextStyle.medium(
                  16,
                  22.4,
                ).copyWith(color: AppColor.disabledText),
              ),
            );
          }
          return ListView.builder(
            key: const PageStorageKey('wrong_answers'),
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: visible.length,
            itemBuilder: (context, index) => _WrongAnswerTile(
              item: visible[index],
              onTap: () => onQuestionTapped(ref, visible[index], opening),
            ),
          );
        },
      ),
    );
  }

  Widget _message({required Widget child}) => ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    children: [
      Padding(
        padding: const EdgeInsets.all(24),
        child: Center(child: child),
      ),
    ],
  );
}
