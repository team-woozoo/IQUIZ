import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// 컨트롤러와 임시 입력 상태는 페이지의 Hook 수명주기에 맞춰 정리
typedef SignUpFormState = ({
  GlobalKey<FormState> formKey,
  TextEditingController email,
  TextEditingController nickname,
  TextEditingController password,
  TextEditingController confirmation,
  ValueNotifier<bool> busy,
  ValueNotifier<Exception?> error,
});

mixin class SignUpState {
  /// 회원가입 폼의 입력 컨트롤러·진행 상태·오류 상태를 생성
  /// build에서 항상 같은 순서로 호출하며 입력 상태는 Hook 수명주기에 맞춰 정리
  SignUpFormState useFormState() => (
    formKey: useMemoized(GlobalKey<FormState>.new),
    email: useTextEditingController(),
    nickname: useTextEditingController(),
    password: useTextEditingController(),
    confirmation: useTextEditingController(),
    busy: useState(false),
    error: useState<Exception?>(null),
  );
}
