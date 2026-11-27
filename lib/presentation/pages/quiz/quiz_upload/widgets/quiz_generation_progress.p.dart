part of '../quiz_upload_page.dart';

const _generationStepMinimum = Duration(seconds: 2);

class _QuizGenerationProgress extends StatefulWidget {
  const _QuizGenerationProgress({
    super.key,
    required this.generation,
    required this.onRetry,
    required this.onPlay,
  });

  final QuizGenerationState generation;
  final VoidCallback onRetry;
  final VoidCallback? onPlay;

  @override
  State<_QuizGenerationProgress> createState() =>
      _QuizGenerationProgressState();
}

class _QuizGenerationProgressState extends State<_QuizGenerationProgress> {
  Timer? _timer;
  int _completedSteps = 0;
  int _availableStep = 0;
  bool _minimumElapsed = false;
  bool _checkingStep = false;

  bool get _failed => widget.generation.status == QuizGenerationStatus.failed;

  @override
  void initState() {
    super.initState();
    _updateAvailableStep();
    _beginStep();
  }

  @override
  void didUpdateWidget(covariant _QuizGenerationProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_failed) {
      _timer?.cancel();
      return;
    }
    _updateAvailableStep();
    _advanceWhenReady();
  }

  void _updateAvailableStep() {
    final generation = widget.generation;
    final reached = switch (generation.status) {
      QuizGenerationStatus.processing => 2,
      QuizGenerationStatus.done => _generationSteps.length,
      _ => generation.jobId == null ? 0 : 1,
    };
    if (reached > _availableStep) {
      _availableStep = reached;
    }
  }

  void _beginStep() {
    _minimumElapsed = false;
    // 각 행을 처음 그린 뒤부터 로딩 표시 시간을 잰다.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _failed) return;
      _timer = Timer(_generationStepMinimum, () {
        _minimumElapsed = true;
        _advanceWhenReady();
      });
    });
  }

  void _advanceWhenReady() {
    if (!_minimumElapsed ||
        _checkingStep ||
        _completedSteps >= _availableStep) {
      return;
    }
    setState(() {
      _completedSteps++;
      _checkingStep = true;
    });
  }

  void _onCheckSettled() {
    if (!mounted || !_checkingStep) return;

    setState(() => _checkingStep = false);
    if (!_failed && _completedSteps < _generationSteps.length) {
      _beginStep();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_failed &&
        !_checkingStep &&
        _completedSteps == _generationSteps.length) {
      return _GenerationCompleteScreen(onPlay: widget.onPlay);
    }
    return _GenerationChecklist(
      completedSteps: _completedSteps,
      onCheckSettled: _checkingStep ? _onCheckSettled : null,
      error: _failed && !_checkingStep ? widget.generation.message : null,
      retryLabel: widget.generation.retryLabel,
      onRetry: widget.onRetry,
    );
  }
}
