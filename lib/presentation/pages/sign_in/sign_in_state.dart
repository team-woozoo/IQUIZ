import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/presentation/pages/sign_in/providers/sign_in_form_provider.dart';

mixin class SignInState {
  /// 로그인 폼 검증용 키
  GlobalKey<FormState> signInFormKey(WidgetRef ref) {
    ref.watch(signInFormProvider.select((_) => true));
    return ref.read(signInFormProvider.notifier).formKey;
  }

  /// 이메일 입력 컨트롤러
  TextEditingController emailController(WidgetRef ref) {
    ref.watch(signInFormProvider.select((_) => true));
    return ref.read(signInFormProvider.notifier).emailController;
  }

  /// 비밀번호 입력 컨트롤러
  TextEditingController passwordController(WidgetRef ref) {
    ref.watch(signInFormProvider.select((_) => true));
    return ref.read(signInFormProvider.notifier).passwordController;
  }

  /// 로그인 요청 진행 여부
  bool isBusy(WidgetRef ref) =>
      ref.watch(signInFormProvider.select((form) => form.busy));

  /// 로그인 요청 실패 오류
  Exception? formError(WidgetRef ref) =>
      ref.watch(signInFormProvider.select((form) => form.error));
}
