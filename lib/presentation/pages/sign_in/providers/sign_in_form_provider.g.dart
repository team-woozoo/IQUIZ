// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SignInForm)
final signInFormProvider = SignInFormProvider._();

final class SignInFormProvider
    extends $NotifierProvider<SignInForm, SignInFormData> {
  SignInFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signInFormProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[signInRouteArgProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          SignInFormProvider.$allTransitiveDependencies0,
        ],
      );

  static final $allTransitiveDependencies0 = signInRouteArgProvider;

  @override
  String debugGetCreateSourceHash() => _$signInFormHash();

  @$internal
  @override
  SignInForm create() => SignInForm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignInFormData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignInFormData>(value),
    );
  }
}

String _$signInFormHash() => r'7d692abf6ca4d841e9173b6a577db3c7c9d66c97';

abstract class _$SignInForm extends $Notifier<SignInFormData> {
  SignInFormData build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SignInFormData, SignInFormData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SignInFormData, SignInFormData>,
              SignInFormData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
