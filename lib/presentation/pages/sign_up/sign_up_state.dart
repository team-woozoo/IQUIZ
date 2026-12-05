import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/presentation/pages/sign_up/providers/sign_up_form_provider.dart';

mixin class SignUpState {
  /// 회원가입 폼 검증용 키
  GlobalKey<FormState> signUpFormKey(WidgetRef ref) {
    ref.watch(signUpFormProvider.select((_) => true));
    return ref.read(signUpFormProvider.notifier).formKey;
  }

  /// 이메일 입력 컨트롤러
  TextEditingController emailController(WidgetRef ref) {
    ref.watch(signUpFormProvider.select((_) => true));
    return ref.read(signUpFormProvider.notifier).emailController;
  }

  /// 닉네임 입력 컨트롤러
  TextEditingController nicknameController(WidgetRef ref) {
    ref.watch(signUpFormProvider.select((_) => true));
    return ref.read(signUpFormProvider.notifier).nicknameController;
  }

  /// 비밀번호 입력 컨트롤러
  TextEditingController passwordController(WidgetRef ref) {
    ref.watch(signUpFormProvider.select((_) => true));
    return ref.read(signUpFormProvider.notifier).passwordController;
  }

  /// 비밀번호 확인 입력 컨트롤러
  TextEditingController confirmationController(WidgetRef ref) {
    ref.watch(signUpFormProvider.select((_) => true));
    return ref.read(signUpFormProvider.notifier).confirmationController;
  }

  /// 회원가입 요청 진행 여부
  bool isBusy(WidgetRef ref) =>
      ref.watch(signUpFormProvider.select((form) => form.busy));

  /// 회원가입 요청 실패 오류
  Exception? formError(WidgetRef ref) =>
      ref.watch(signUpFormProvider.select((form) => form.error));
}
