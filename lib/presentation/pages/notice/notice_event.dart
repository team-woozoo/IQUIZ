import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/core/logger/log.dart';
import 'package:url_launcher/url_launcher.dart';

mixin class NoticeEvent {
  /// 업데이트 [uri]를 외부 앱으로 열고 실패하면 안내 메시지를 표시
  /// 스킴이 없는 주소는 열지 않으며 실행 오류는 로그에 기록
  Future<void> onUpdateTapped(WidgetRef ref, Uri uri) async {
    final context = ref.context;
    if (!uri.hasScheme) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('업데이트 주소가 올바르지 않습니다.')));
      return;
    }

    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened) throw StateError('업데이트 주소를 열 수 없습니다.');
    } catch (error, stackTrace) {
      Log.e('업데이트 페이지 열기 실패', error: error, stackTrace: stackTrace);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('업데이트 페이지를 열지 못했습니다.')));
    }
  }
}
