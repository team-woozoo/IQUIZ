part of '../quiz_result_page.dart';

class _QuizResultHeader extends ConsumerWidget with QuizResultState {
  const _QuizResultHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = resultData(ref)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('모든 문제를 풀었어요!', style: AppTextStyle.semiBold(28, 36.4)),
          const SizedBox(height: 4),
          Text(
            data.materialTitle ?? '학습 결과',
            style: AppTextStyle.reqular(
              15,
              21.75,
            ).copyWith(color: AppColor.secondaryText),
          ),
        ],
      ),
    );
  }
}
