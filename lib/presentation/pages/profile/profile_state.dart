import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/features/auth/repositories/entities/user_entity.dart';
import 'package:iquiz/features/learning_profile/repositories/entities/cognitive_type_score_entity.dart';
import 'package:iquiz/features/learning_profile/repositories/entities/weak_concept_entity.dart';
import 'package:iquiz/presentation/pages/home/providers/my_weak_concepts_provider.dart';
import 'package:iquiz/presentation/pages/profile/providers/my_cognitive_type_scores_provider.dart';
import 'package:iquiz/presentation/providers/user/user_auth_provider.dart';

mixin class ProfileState {
  /// 프로필에 표시할 사용자 정보의 변경만 구독
  UserEntity? profileUser(WidgetRef ref) =>
      ref.watch(userAuthProvider.select((auth) => auth.user));

  /// 문제 인지 유형별 학습 분석의 데이터·로딩·오류 상태를 구독
  AsyncValue<List<CognitiveTypeScoreEntity>> scoresAsync(WidgetRef ref) =>
      ref.watch(myCognitiveTypeScoresProvider);

  /// 맞춤 복습에 사용할 약한 개념 목록의 비동기 상태를 구독
  AsyncValue<List<WeakConceptEntity>> weakConceptsAsync(WidgetRef ref) =>
      ref.watch(myWeakConceptsProvider);
}
