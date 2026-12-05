import 'dart:math';

import 'package:flutter/material.dart';
import 'package:iquiz/core/logger/log.dart';

abstract final class AppSize {
  static late double topInset;
  static late double bottomInset;
  static late double _screenWidth;
  static late double _screenHeight;
  static late double originScreenWidth;
  static late double originScreenHeight;

  static bool _isInitialized = false;

  // (412 * 915)
  static double ratioHeight(double givenHeight) =>
      (givenHeight / 915) * _screenHeight;

  static double ratioWidth(double givenWidth) =>
      (givenWidth / 412) * _screenWidth;

  static double pxToRatio(double pxHeight) {
    return min(1.0, pxHeight / _screenHeight);
  }

  /// 현재 화면의 하단 시스템 여백을 반환한다.
  static double bottomInsetOf(BuildContext context) => max(
    MediaQuery.viewPaddingOf(context).bottom,
    MediaQuery.paddingOf(context).bottom,
  );

  static void init(BuildContext context) {
    if (_isInitialized) return;
    topInset = MediaQuery.paddingOf(context).top;
    bottomInset = bottomInsetOf(context);
    _screenWidth = MediaQuery.sizeOf(context).width;
    _screenHeight = MediaQuery.sizeOf(context).height;
    originScreenWidth = MediaQuery.sizeOf(context).width;
    originScreenHeight = MediaQuery.sizeOf(context).height;

    Log.i('bottom inset: $bottomInset');

    _isInitialized = true;
  }
}
