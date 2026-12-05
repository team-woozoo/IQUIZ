// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AppConfig)
final appConfigProvider = AppConfigProvider._();

final class AppConfigProvider
    extends $StreamNotifierProvider<AppConfig, ConfigEntity> {
  AppConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appConfigHash();

  @$internal
  @override
  AppConfig create() => AppConfig();
}

String _$appConfigHash() => r'd5728b228abb33d07d9263c93e3c4407e01d037e';

abstract class _$AppConfig extends $StreamNotifier<ConfigEntity> {
  Stream<ConfigEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ConfigEntity>, ConfigEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ConfigEntity>, ConfigEntity>,
              AsyncValue<ConfigEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
