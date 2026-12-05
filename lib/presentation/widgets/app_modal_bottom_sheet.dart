import 'package:flutter/material.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';

/// 화면 어디에서든 동일한 스타일로 표시할 수 있는 플로팅 바텀 시트.
class AppModalBottomSheet extends StatelessWidget {
  const AppModalBottomSheet({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.actions,
    this.contentSpacing = 15,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final Widget? actions;
  final double contentSpacing;

  static Future<T?> show<T>(BuildContext context, WidgetBuilder builder) {
    return showModalBottomSheet<T>(
      context: context,
      builder: (context) => AnimatedPadding(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
            child: builder(context),
          ),
        ),
      ),
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: false,
      backgroundColor: Colors.transparent,
      barrierColor: const Color(0x33000000),
      elevation: 0,
      constraints: const BoxConstraints(maxWidth: 720),
    );
  }

  @override
  Widget build(BuildContext context) => Material(
    color: AppColor.white,
    borderRadius: BorderRadius.circular(24),
    clipBehavior: Clip.antiAlias,
    child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(
            child: DecoratedBox(
              decoration: ShapeDecoration(
                color: Color(0xFFE6E8EB),
                shape: StadiumBorder(),
              ),
              child: SizedBox(width: 100, height: 4),
            ),
          ),
          const SizedBox(height: 31),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.title3,
                  ),
                ),
                if (subtitle case final String description) ...[
                  const SizedBox(height: 6),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.reqular(
                      16,
                      22.4,
                    ).copyWith(color: AppColor.secondaryText),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: contentSpacing),
          child,
          if (actions case final Widget footer) ...[
            SizedBox(height: contentSpacing),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: footer,
            ),
          ],
        ],
      ),
    ),
  );
}

/// 확인 동작과 시트를 닫는 버튼을 세로로 배치한다.
class AppModalBottomSheetActions extends StatelessWidget {
  const AppModalBottomSheetActions({
    super.key,
    this.confirmLabel,
    this.onConfirm,
  });

  final String? confirmLabel;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    const minimumSize = Size(double.infinity, 52);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (confirmLabel case final String label)
          FilledButton(
            onPressed: onConfirm,
            style: FilledButton.styleFrom(
              minimumSize: minimumSize,
              shape: shape,
              backgroundColor: AppColor.sheetAccent,
              disabledBackgroundColor: AppColor.sheetDisabled,
              foregroundColor: AppColor.white,
              disabledForegroundColor: AppColor.white,
              textStyle: AppTextStyle.title4,
            ),
            child: Text(label),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          style: TextButton.styleFrom(
            minimumSize: minimumSize,
            shape: shape,
            foregroundColor: AppColor.dark,
            textStyle: AppTextStyle.reqular(16, 22.4),
          ),
          child: const Text('닫기'),
        ),
      ],
    );
  }
}
