import 'package:flutter/material.dart';
import 'package:inspire_blur/inspire_blur.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/core/services/app_size.dart';
import 'package:iquiz/core/services/bounce_tapper.dart';

const _buttonHeight = 52.0;

enum BottomNavigationActionStyle { filled, text, bouncing }

class BottomNavigationAction {
  const BottomNavigationAction({
    required this.label,
    required this.onPressed,
    this.key,
    this.backgroundColor,
    this.foregroundColor,
    this.style = BottomNavigationActionStyle.filled,
  });

  final String label;
  final VoidCallback? onPressed;
  final Key? key;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final BottomNavigationActionStyle style;
}

class BaseBottomNavigationBar extends StatelessWidget {
  const BaseBottomNavigationBar._(
    this._direction, {
    super.key,
    required this.primary,
    required this.secondary,
    required this.header,
    required this.blurred,
  });

  /// 보조 버튼이 있으면 주요 버튼의 왼쪽에 배치한다.
  factory BaseBottomNavigationBar.horizontal({
    Key? key,
    required BottomNavigationAction primary,
    BottomNavigationAction? secondary,
    Widget? header,
    bool blurred = true,
  }) => BaseBottomNavigationBar._(
    Axis.horizontal,
    key: key,
    primary: primary,
    secondary: secondary,
    header: header,
    blurred: blurred,
  );

  /// 보조 버튼이 있으면 주요 버튼의 아래에 배치한다.
  factory BaseBottomNavigationBar.vertical({
    Key? key,
    required BottomNavigationAction primary,
    BottomNavigationAction? secondary,
    Widget? header,
    bool blurred = true,
  }) => BaseBottomNavigationBar._(
    Axis.vertical,
    key: key,
    primary: primary,
    secondary: secondary,
    header: header,
    blurred: blurred,
  );

  final BottomNavigationAction primary;
  final BottomNavigationAction? secondary;
  final Widget? header;
  final bool blurred;
  final Axis _direction;

  @override
  Widget build(BuildContext context) {
    final primaryButton = _BottomNavigationButton(
      action: primary,
      compact: blurred,
    );
    final secondaryAction = secondary;
    final secondaryButton = secondaryAction == null
        ? null
        : _BottomNavigationButton(action: secondaryAction, compact: blurred);
    final buttons = switch ((_direction, secondaryButton)) {
      (_, null) => primaryButton,
      (Axis.horizontal, final Widget secondaryButton) => Row(
        children: [
          Expanded(child: secondaryButton),
          const SizedBox(width: 10),
          Expanded(child: primaryButton),
        ],
      ),
      (Axis.vertical, final Widget secondaryButton) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [primaryButton, secondaryButton],
      ),
    };

    final singleRow =
        _direction == Axis.horizontal && header == null && blurred;
    final content = singleRow
        ? SizedBox(height: _buttonHeight, child: buttons)
        : SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20, 24, 20, blurred ? 0 : 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [?header, buttons],
            ),
          );

    if (blurred) {
      // 버튼을 시스템 제스처 영역보다 10 위에 놓고, 한 줄 바는 위쪽에도 같은 여백을 둔다.
      final bottomPadding = AppSize.bottomInsetOf(context) + 10;
      return SizedBox(
        width: double.infinity,
        child: Stack(
          children: [
            const Positioned.fill(child: BottomBarBackground()),
            Padding(
              padding: singleRow
                  ? EdgeInsets.fromLTRB(16, bottomPadding, 16, bottomPadding)
                  : EdgeInsets.only(bottom: bottomPadding),
              child: content,
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, -6),
            blurRadius: 12,
          ),
        ],
      ),
      child: content,
    );
  }
}

class _BottomNavigationButton extends StatelessWidget {
  _BottomNavigationButton({required this.action, required this.compact})
    : super(key: action.key);

  final BottomNavigationAction action;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    switch (action.style) {
      case BottomNavigationActionStyle.text:
        final foreground = action.foregroundColor ?? AppColor.dark;
        return TextButton(
          onPressed: action.onPressed,
          style: TextButton.styleFrom(
            foregroundColor: foreground,
            disabledForegroundColor: foreground,
            backgroundColor: action.backgroundColor,
            minimumSize: const Size.fromHeight(_buttonHeight),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            textStyle: AppTextStyle.reqular(16, 22.4),
          ),
          child: Text(action.label, textAlign: TextAlign.center),
        );
      case BottomNavigationActionStyle.filled:
        return FilledButton(
          onPressed: action.onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: action.backgroundColor ?? AppColor.brandColor,
            foregroundColor: action.foregroundColor ?? AppColor.white,
            minimumSize: Size.fromHeight(compact ? _buttonHeight : 52.4),
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: compact ? 14 : 15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: AppTextStyle.semiBold(16, 22.4),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(action.label, textAlign: TextAlign.center),
        );
      case BottomNavigationActionStyle.bouncing:
        return Semantics(
          button: true,
          enabled: action.onPressed != null,
          child: BounceTapper(
            enable: action.onPressed != null,
            highlightColor: AppColor.darkTransparent,
            onTap: action.onPressed,
            child: Container(
              height: _buttonHeight,
              decoration: BoxDecoration(
                color: action.backgroundColor ?? AppColor.brandColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  action.label,
                  style: AppTextStyle.title4.copyWith(
                    color: action.foregroundColor ?? AppColor.white,
                  ),
                ),
              ),
            ),
          ),
        );
    }
  }
}

/// 스크롤 본문 위에 놓는 하단 바의 블러와 흰색 그라데이션.
class BottomBarBackground extends StatelessWidget {
  const BottomBarBackground({super.key});

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Inspire.backdropBlur(
      config: InspireBlurConfig.bottomToTop(
        sigma: 16,
        fadeCurve: Curves.linear,
      ),
      child: const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColor.lightTransparent, AppColor.white],
          ),
        ),
      ),
    ),
  );
}
