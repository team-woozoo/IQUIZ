import 'package:flutter/material.dart';
import 'package:iquiz/presentation/widgets/button/base_bottom_navigation_bar.dart';

const _generationActionPadding = EdgeInsets.fromLTRB(4, 0, 4, 14);

/// 본문을 하단 바 뒤까지 그려 공통 바의 투명도와 배경 블러를 유지
class QuizUploadActionLayout extends StatelessWidget {
  const QuizUploadActionLayout({super.key, required this.child, this.action});

  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      child,
      if (action case final Widget button)
        Align(alignment: Alignment.bottomCenter, child: button),
    ],
  );
}

class QuizUploadAction extends StatelessWidget {
  const QuizUploadAction({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Padding(
    padding: _generationActionPadding,
    child: BaseBottomNavigationBar.horizontal(
      primary: BottomNavigationAction(
        label: label,
        onPressed: onPressed,
        backgroundColor: onPressed == null
            ? const Color(0xFFF6EAFC)
            : const Color(0xFFAD36E3),
        style: BottomNavigationActionStyle.bouncing,
      ),
    ),
  );
}
