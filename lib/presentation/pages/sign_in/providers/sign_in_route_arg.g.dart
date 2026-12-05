// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_route_arg.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(signInRouteArg)
final signInRouteArgProvider = SignInRouteArgProvider._();

final class SignInRouteArgProvider
    extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  SignInRouteArgProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signInRouteArgProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$signInRouteArgHash();

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    return signInRouteArg(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$signInRouteArgHash() => r'73057a70136a53cfff5b7c7236160dd8c438acd7';
