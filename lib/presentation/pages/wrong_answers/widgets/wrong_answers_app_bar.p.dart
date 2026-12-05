part of '../wrong_answers_page.dart';

class _WrongAnswersAppBar extends StatelessWidget with WrongAnswersEvent {
  const _WrongAnswersAppBar();

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 56,
    child: Row(
      children: [
        const SizedBox(width: 16),
        Expanded(child: Text('오답노트', style: AppTextStyle.semiBold(24, 31.2))),
        IconButton(
          tooltip: '오답 검색',
          constraints: const BoxConstraints.tightFor(width: 56, height: 56),
          padding: EdgeInsets.zero,
          onPressed: null,
          icon: SvgPicture.asset('assets/icons/note_search.svg'),
        ),
        IconButton(
          tooltip: '학습 자료 업로드',
          constraints: const BoxConstraints.tightFor(width: 56, height: 56),
          padding: EdgeInsets.zero,
          onPressed: () => onUploadTapped(context),
          icon: SvgPicture.asset('assets/icons/note_add.svg'),
        ),
      ],
    ),
  );
}
