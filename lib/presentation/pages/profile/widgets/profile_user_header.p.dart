part of '../profile_page.dart';

class _ProfileUserHeader extends HookConsumerWidget
    with ProfileState, ProfileEvent {
  const _ProfileUserHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = profileUser(ref);
    final signingOut = useState(false);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user?.nickname ?? '학습자',
                  style: AppTextStyle.medium(16, 22.4),
                ),
                const SizedBox(height: 4),
                if (user != null)
                  Text(
                    user.email,
                    style: AppTextStyle.reqular(
                      14,
                      20.3,
                    ).copyWith(color: AppColor.secondaryText),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          TextButton(
            onPressed: signingOut.value
                ? null
                : () => onSignOutTapped(ref, signingOut),
            style: TextButton.styleFrom(
              foregroundColor: AppColor.dark,
              padding: EdgeInsets.zero,
              minimumSize: const Size(49, 44),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              textStyle: AppTextStyle.medium(14, 19.6),
            ),
            child: signingOut.value
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('로그아웃'),
          ),
        ],
      ),
    );
  }
}
