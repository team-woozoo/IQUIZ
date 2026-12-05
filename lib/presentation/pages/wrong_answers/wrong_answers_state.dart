import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/features/quiz/repositories/entities/study_material_entity.dart';
import 'package:iquiz/features/quiz/repositories/entities/wrong_answer_entity.dart';
import 'package:iquiz/presentation/pages/wrong_answers/providers/my_wrong_answers_provider.dart';
import 'package:iquiz/presentation/providers/material/material_providers.dart';

mixin class WrongAnswersState {
  /// 미해결 오답 목록의 데이터·로딩·오류 상태를 구독
  AsyncValue<List<WrongAnswerEntity>> answersAsync(WidgetRef ref) =>
      ref.watch(myWrongAnswersProvider);

  /// 오답의 자료별 필터를 구성할 학습 자료 목록의 비동기 상태를 구독
  AsyncValue<List<StudyMaterialEntity>> materialsAsync(WidgetRef ref) =>
      ref.watch(myMaterialsProvider);

  /// [materials]와 [answers]를 합쳐 자료 ID별 제목을 구성
  /// 자료 목록에 없는 항목도 오답 정보로 보완하며 같은 ID는 오답의 제목을 사용
  Map<int, String> materialTitles(
    AsyncValue<List<StudyMaterialEntity>> materials,
    AsyncValue<List<WrongAnswerEntity>> answers,
  ) => {
    for (final material
        in materials.asData?.value ?? const <StudyMaterialEntity>[])
      material.materialId: material.title,
    for (final answer in answers.asData?.value ?? const <WrongAnswerEntity>[])
      answer.materialId: answer.materialTitle,
  };

  List<WrongAnswerEntity> answersForMaterial(
    List<WrongAnswerEntity> items,
    int? materialId,
  ) {
    if (materialId == null) return items;
    return items.where((item) => item.materialId == materialId).toList();
  }
}
