import 'dart:typed_data';

typedef SelectedQuizPdf = ({Uint8List bytes, String fileName});

typedef QuizUploadRouteArg = ({
  int? materialId,
  String? materialTitle,
  int? conceptId,
  String? conceptName,
});

enum QuizUploadSource { pdf, material, concept }

extension QuizUploadRouteArgExtension on QuizUploadRouteArg {
  QuizUploadSource get source => switch ((conceptId, materialId)) {
    (int(), _) => QuizUploadSource.concept,
    (_, int()) => QuizUploadSource.material,
    _ => QuizUploadSource.pdf,
  };

  String? get title => conceptName ?? materialTitle;
}
