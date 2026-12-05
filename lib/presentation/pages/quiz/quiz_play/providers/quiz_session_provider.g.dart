// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(QuizSession)
final quizSessionProvider = QuizSessionProvider._();

final class QuizSessionProvider
    extends $NotifierProvider<QuizSession, QuizSessionData> {
  QuizSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quizSessionProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[quizRouteArgProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          QuizSessionProvider.$allTransitiveDependencies0,
        ],
      );

  static final $allTransitiveDependencies0 = quizRouteArgProvider;

  @override
  String debugGetCreateSourceHash() => _$quizSessionHash();

  @$internal
  @override
  QuizSession create() => QuizSession();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuizSessionData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuizSessionData>(value),
    );
  }
}

String _$quizSessionHash() => r'2e6249b4527c34cc2c9ae134f04aaf0fa130b2f6';

abstract class _$QuizSession extends $Notifier<QuizSessionData> {
  QuizSessionData build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<QuizSessionData, QuizSessionData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<QuizSessionData, QuizSessionData>,
              QuizSessionData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
