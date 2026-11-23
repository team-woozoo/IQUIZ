part of '../quiz_upload_page.dart';

class _GenerationCompleteScreen extends StatelessWidget {
  const _GenerationCompleteScreen({required this.onPlay});

  final VoidCallback? onPlay;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return _UploadActionLayout(
      action: _GenerationAction(label: '문제 풀기', onPressed: onPlay),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16, 16, 16, _generationActionHeight + 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              liveRegion: true,
              header: true,
              child: Text('문제를 생성했어요!', style: AppTextStyle.semiBold(28, 36.4)),
            ),
            const SizedBox(height: 4),
            Text(
              '나만의 문제를 지금 바로 풀어보세요',
              style: AppTextStyle.reqular(
                15,
                21.75,
              ).copyWith(color: AppColor.secondaryText),
            ),
            const SizedBox(height: 74),
            Center(
              child: ExcludeSemantics(
                child: Lottie.asset(
                  'assets/lottie/quiz_generation_complete.json',
                  // 270px 원본의 양옆에 축하 조각이 움직일 여백을 포함한다.
                  width: 294,
                  height: 270,
                  fit: BoxFit.contain,
                  controller: reduceMotion
                      ? const AlwaysStoppedAnimation(1.0)
                      : null,
                  repeat: false,
                  filterQuality: FilterQuality.high,
                  options: LottieOptions(enableApplyingOpacityToLayers: true),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
