part of '../quiz_upload_page.dart';

class _QuizQuestionCountSelector extends HookWidget {
  const _QuizQuestionCountSelector({required this.initial});

  final int? initial;

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController(text: initial?.toString());
    final input = useValueListenable(controller);
    final count = int.tryParse(input.text);

    void confirm() {
      final value = int.tryParse(controller.text);
      if (value != null &&
          value > 0 &&
          ModalRoute.of(context)?.isCurrent == true) {
        Navigator.of(context).pop(value);
      }
    }

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColor.divider),
    );
    return AppModalBottomSheet(
      title: _questionCountTitle,
      subtitle: _questionCountDescription,
      contentSpacing: 31,
      actions: AppModalBottomSheetActions(
        confirmLabel: '선택완료',
        onConfirm: count == null || count < 1 ? null : confirm,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onSubmitted: (_) => confirm(),
          style: AppTextStyle.reqular(16, 22.4),
          decoration: InputDecoration(
            hintText: '문제 수 입력',
            hintStyle: AppTextStyle.reqular(
              16,
              22.4,
            ).copyWith(color: const Color(0xFFA5A5AF)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            constraints: const BoxConstraints(minHeight: 52),
            enabledBorder: border,
            focusedBorder: border.copyWith(
              borderSide: const BorderSide(color: Color(0xFFAD36E3)),
            ),
          ),
        ),
      ),
    );
  }
}
