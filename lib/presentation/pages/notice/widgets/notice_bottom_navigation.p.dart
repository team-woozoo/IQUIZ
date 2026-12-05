part of '../notice_page.dart';

class _NoticeBottomNavigation extends ConsumerWidget
    with NoticeState, NoticeEvent {
  const _NoticeBottomNavigation();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = configInfo(ref).asData?.value;
    return BaseBottomNavigationBar.horizontal(
      primary: BottomNavigationAction(
        label: '업데이트',
        onPressed: config == null
            ? null
            : () => onUpdateTapped(ref, config.noticeUrl),
        style: BottomNavigationActionStyle.bouncing,
      ),
    );
  }
}
