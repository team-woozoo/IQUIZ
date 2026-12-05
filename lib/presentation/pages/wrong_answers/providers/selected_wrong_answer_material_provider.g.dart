// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_wrong_answer_material_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SelectedWrongAnswerMaterial)
final selectedWrongAnswerMaterialProvider =
    SelectedWrongAnswerMaterialProvider._();

final class SelectedWrongAnswerMaterialProvider
    extends $NotifierProvider<SelectedWrongAnswerMaterial, int?> {
  SelectedWrongAnswerMaterialProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedWrongAnswerMaterialProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedWrongAnswerMaterialHash();

  @$internal
  @override
  SelectedWrongAnswerMaterial create() => SelectedWrongAnswerMaterial();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int?>(value),
    );
  }
}

String _$selectedWrongAnswerMaterialHash() =>
    r'bc0d522d75a9b7cfe9b2df4b0ae6512282c5a65b';

abstract class _$SelectedWrongAnswerMaterial extends $Notifier<int?> {
  int? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int?, int?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int?, int?>,
              int?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
