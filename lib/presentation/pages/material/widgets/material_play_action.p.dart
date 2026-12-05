part of '../material_detail_page.dart';

class _MaterialPlayAction extends StatelessWidget {
  const _MaterialPlayAction({
    required this.onPressed,
    required this.onGenerate,
    this.busy = false,
  });

  final VoidCallback? onPressed;
  final VoidCallback onGenerate;
  final bool busy;

  @override
  Widget build(BuildContext context) => BaseBottomNavigationBar.horizontal(
    primary: BottomNavigationAction(
      key: const ValueKey('material_generate_button'),
      label: '문제 생성',
      onPressed: onGenerate,
      style: BottomNavigationActionStyle.bouncing,
    ),
    secondary: BottomNavigationAction(
      key: const ValueKey('material_play_button'),
      label: busy ? '불러오는 중...' : '기존 문제',
      onPressed: busy ? null : onPressed,
      backgroundColor: AppColor.splashBackground,
      foregroundColor: AppColor.dark,
      style: BottomNavigationActionStyle.bouncing,
    ),
  );
}
