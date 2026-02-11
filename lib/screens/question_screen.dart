import 'package:flutter/material.dart';
import 'dart:async';
import '../models/question.dart';
import '../data/media_content.dart';
import '../models/team.dart';
import '../core/game_engine.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:video_player/video_player.dart';

enum ActivePerk { none, double, steal, handOver }

class QuestionScreen extends StatefulWidget {
  final Question question;
  final GameEngine engine;

  const QuestionScreen({
    super.key,
    required this.question,
    required this.engine,
  });

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  ActivePerk activePerk = ActivePerk.none;

  final AudioPlayer _audioPlayer = AudioPlayer();
  VideoPlayerController? _videoController;

  bool showResult = false;
  bool lastCorrect = false;
  int lastPointsDelta = 0;

  int stealTimer = 6;
  Timer? stealCountdown;

  // Video control flags
  bool _videoInitAttempted = false;
  bool _endListenerAdded = false;

  Future<void> _initializeVideoIfNeeded() async {
    if (_videoInitAttempted) return;
    _videoInitAttempted = true;

    final m = widget.question.media;
    if (m == null || m.type != MediaType.video) return;

    _videoController = VideoPlayerController.asset(m.assetPath);

    try {
      await _videoController!.initialize();
      if (mounted) setState(() {});
    } catch (e) {
      debugPrint("Video initialization failed: $e");
      if (mounted) setState(() {});
    }
  }

  void _openZoomImage(MediaContent m) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (_) => GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Center(
            child: InteractiveViewer(
              minScale: 1.0,
              maxScale: 4.0,
              child: Image.asset(
                m.assetPath,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool get isMedia => widget.question.type == QuestionType.mediaJudge;

  @override
  void initState() {
    super.initState();
    // No automatic video initialization

    stealCountdown = Timer.periodic(
      const Duration(seconds: 1),
      (t) {
        if (stealTimer == 0) {
          t.cancel();
        } else {
          setState(() => stealTimer--);
        }
      },
    );
  }

  @override
  void dispose() {
    stealCountdown?.cancel();
    _audioPlayer.dispose();
    _videoController?.removeListener(_videoListener);
    _videoController?.pause();
    _videoController?.dispose();
    super.dispose();
  }

  void _videoListener() {
    final controller = _videoController;
    if (controller == null || !mounted) return;

    if (controller.value.position >= controller.value.duration) {
      controller.seekTo(Duration.zero);
      controller.pause();
      setState(() {});
    }
  }

  int _previewPoints() {
    final base = widget.question.currentPoints;
    if (activePerk == ActivePerk.double) return base * 2;
    if (activePerk == ActivePerk.handOver) return base ~/ 2;
    return base;
  }

  void _consumePerk() {
    final a = widget.engine.currentTeam;
    final b = widget.engine.otherTeam;

    switch (activePerk) {
      case ActivePerk.double:
        a.doublePerk--;
        break;
      case ActivePerk.handOver:
        a.handOverPerk--;
        break;
      case ActivePerk.steal:
        b.stealPerk--;
        break;
      default:
        break;
    }
  }

  Future<void> _finish({
    required bool correct,
    required int delta,
  }) async {
    setState(() {
      showResult = true;
      lastCorrect = correct;
      lastPointsDelta = delta;
    });

    await Future.delayed(const Duration(seconds: 1));
    widget.engine.nextTurn();
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.engine.currentTeam;
    final b = widget.engine.otherTeam;

    final playing =
        (activePerk == ActivePerk.steal || activePerk == ActivePerk.handOver)
            ? b
            : a;

    return Scaffold(
      backgroundColor: const Color(0xFFededed),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        const SizedBox(height: 22),
                        _playingHeader(playing),
                        const SizedBox(height: 26),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Text(
                                  a.name,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    _perk('Double', ActivePerk.double,
                                        a.doublePerk, Colors.green.shade200),
                                    const SizedBox(width: 12),
                                    _perk('Hand-Over', ActivePerk.handOver,
                                        a.handOverPerk, Colors.blue.shade200),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(width: 60),
                            Column(
                              children: [
                                Text(
                                  b.name,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 10),
                                _perk('Steal', ActivePerk.steal,
                                    b.stealPerk, Colors.red.shade200),
                                const SizedBox(height: 6),
                                Text(
                                  stealTimer > 0
                                      ? 'Steal in $stealTimer'
                                      : 'Steal closed',
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 72),

                        if (activePerk == ActivePerk.handOver) _handOverNotice(),

                        if (isMedia && widget.question.media != null) ...[
                          const SizedBox(height: 12),
                          _media(widget.question.media!),
                        ],

                        const SizedBox(height: 30),

                        Directionality(
                          textDirection: TextDirection.rtl,
                          child: Text(
                            widget.question.text,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                        ),

                        const SizedBox(height: 72),

                        isMedia ? _mediaJudge() : _mcq(),

                        const SizedBox(height: 32),

                        Column(
                          children: [
                            _pointsBox(),
                            if (widget.question.wrongAttempts == 1)
                              _resetValueButton(),
                          ],
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (showResult) _resultOverlay(),
          ],
        ),
      ),
    );
  }

  Widget _playingHeader(Team team) {
    Color? border;
    if (activePerk == ActivePerk.steal) border = Colors.red;
    if (activePerk == ActivePerk.handOver) border = Colors.blue;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border:
            border != null ? Border.all(color: border, width: 5) : null,
      ),
      child: Text(
        '${team.name} is now playing',
        style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _perk(
    String label,
    ActivePerk perk,
    int count,
    Color color,
  ) {
    final selected = activePerk == perk;

    return GestureDetector(
      onTap: count > 0
          ? () => setState(
              () => activePerk = selected ? ActivePerk.none : perk)
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? color : Colors.white,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.grey.shade700, width: 2.5),
        ),
        child: Text(
          '$label ($count)',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }

  Widget _mcq() {
    return Wrap(
      spacing: 26,
      runSpacing: 26,
      children: widget.question.options.map((opt) {
        return SizedBox(
          width: 300,
          height: 82,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.black54, width: 2.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
            ),
            onPressed: () {
              final correct = opt == widget.question.answer;
              final base = widget.question.currentPoints;
              int delta = 0;

              if (activePerk != ActivePerk.none) {
                _consumePerk();
              }

              if (activePerk == ActivePerk.handOver) {
                if (correct) {
                  delta = base ~/ 2;
                  widget.engine.addScore(widget.engine.otherTeam, delta);
                  widget.question.answeredCorrectly = true;
                } else {
                  delta = -base;
                  widget.engine.addScore(widget.engine.otherTeam, delta);
                  widget.question.markWrong();
                }
                _finish(correct: correct, delta: delta);
                return;
              }

              if (activePerk == ActivePerk.steal) {
                if (correct) {
                  delta = base;
                  widget.engine.addScore(widget.engine.otherTeam, delta);
                  widget.question.answeredCorrectly = true;
                } else {
                  widget.question.markWrong();
                }
                _finish(correct: correct, delta: delta);
                return;
              }

              if (correct) {
                delta = activePerk == ActivePerk.double ? base * 2 : base;
                widget.engine.addScore(widget.engine.currentTeam, delta);
                widget.question.answeredCorrectly = true;
              } else {
                widget.question.markWrong();
              }

              _finish(correct: correct, delta: delta);
            },
            child: Text(
              opt,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _mediaJudge() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _judgeButton(
          label: 'Correct',
          borderColor: Colors.green,
          onTap: () => _handleMedia(true),
        ),
        _judgeButton(
          label: 'Show Answer',
          borderColor: Colors.black,
          onTap: _showAnswer,
        ),
        _judgeButton(
          label: 'Wrong',
          borderColor: Colors.red,
          onTap: () => _handleMedia(false),
        ),
      ],
    );
  }

  Widget _judgeButton({
    required String label,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: borderColor, width: 3),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: borderColor,
          ),
        ),
      ),
    );
  }

  void _handleMedia(bool correct) {
    final base = widget.question.currentPoints;
    int delta = 0;

    if (activePerk != ActivePerk.none) {
      _consumePerk();
    }

    if (activePerk == ActivePerk.handOver) {
      if (correct) {
        delta = base ~/ 2;
        widget.engine.addScore(widget.engine.otherTeam, delta);
        widget.question.answeredCorrectly = true;
      } else {
        delta = -base;
        widget.engine.addScore(widget.engine.otherTeam, delta);
        widget.question.markWrong();
      }
      _finish(correct: correct, delta: delta);
      return;
    }

    if (activePerk == ActivePerk.steal) {
      if (correct) {
        delta = base;
        widget.engine.addScore(widget.engine.otherTeam, delta);
        widget.question.answeredCorrectly = true;
      } else {
        widget.question.markWrong();
      }
      _finish(correct: correct, delta: delta);
      return;
    }

    if (correct) {
      delta = activePerk == ActivePerk.double ? base * 2 : base;
      widget.engine.addScore(widget.engine.currentTeam, delta);
      widget.question.answeredCorrectly = true;
    } else {
      widget.question.markWrong();
    }

    _finish(correct: correct, delta: delta);
  }

  void _showAnswer() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Correct Answer:'),
        content: Text(
          widget.question.correctAnswer ?? '',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }

  Widget _pointsBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.yellow,
        borderRadius: BorderRadius.circular(34),
        border: Border.all(color: Colors.black, width: 3),
      ),
      child: Text(
        'Points: ${_previewPoints()}',
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _media(MediaContent m) {
    switch (m.type) {
      case MediaType.image:
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: GestureDetector(
            onTap: () => _openZoomImage(m),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: Image.asset(
                m.assetPath,
                height: m.height ?? 370,
                fit: BoxFit.contain,
              ),
            ),
          ),
        );

      case MediaType.audio:
        return GestureDetector(
          onTap: () async {
            await _audioPlayer.stop();
            await _audioPlayer.play(
              AssetSource(m.assetPath.replaceFirst('assets/', '')),
            );
          },
          child: const Icon(Icons.volume_up, size: 90),
        );

      case MediaType.video:
        final controller = _videoController;
        final isInitialized = controller != null && controller.value.isInitialized;

        // Add end listener only once
        if (isInitialized && !_endListenerAdded) {
          controller.addListener(_videoListener);
          _endListenerAdded = true;
        }

        if (!isInitialized) {
          return GestureDetector(
            onTap: () async {
              await _initializeVideoIfNeeded();
              if (controller?.value.isInitialized == true && mounted) {
                await controller!.play();
                setState(() {});
              }
            },
            child: Container(
              height: 240,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.65),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: _videoInitAttempted && !isInitialized
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Icon(
                        Icons.play_circle_fill_rounded,
                        size: 100,
                        color: Colors.white70,
                      ),
              ),
            ),
          );
        }

        // Initialized video – tap to play/pause/replay
        return GestureDetector(
          onTap: () {
            if (controller.value.isPlaying) {
              controller.pause();
            } else {
              // If near or at end → restart
              if (controller.value.position >=
                  controller.value.duration - const Duration(milliseconds: 300)) {
                controller.seekTo(Duration.zero);
              }
              controller.play();
            }
            if (mounted) setState(() {});
          },
          child: AspectRatio(
            aspectRatio: controller.value.aspectRatio,
            child: Stack(
              alignment: Alignment.center,
              children: [
                VideoPlayer(controller),
                AnimatedOpacity(
                  opacity: controller.value.isPlaying ? 0.0 : 0.9,
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    controller.value.position >= controller.value.duration - const Duration(milliseconds: 300)
                        ? Icons.replay_rounded
                        : Icons.play_circle_fill_rounded,
                    size: 110,
                    color: Colors.white.withOpacity(0.85),
                  ),
                ),
              ],
            ),
          ),
        );
    }
  }

  Widget _handOverNotice() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.blue, width: 2.5),
      ),
      child: const Directionality(
        textDirection: TextDirection.rtl,
        child: Text(
          ' تسليم السؤال:\n'
          '✔ إجابة صحيحة: +50% من نقاط السؤال\n'
          '✖ إجابة خاطئة: -100% من نقاط السؤال',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _resetValueButton() {
    return TextButton(
      onPressed: () {
        setState(() {
          widget.question.resetValue();
        });
      },
      child: const Text(
        'Reset Value',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black54,
        ),
      ),
    );
  }

  Widget _resultOverlay() {
    return Container(
      color: Colors.black45,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 42, vertical: 32),
          decoration: BoxDecoration(
            color: lastCorrect ? Colors.green.shade200 : Colors.red.shade200,
            borderRadius: BorderRadius.circular(26),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                lastCorrect ? 'CORRECT!' : 'WRONG!',
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                lastPointsDelta >= 0 ? '+$lastPointsDelta' : '$lastPointsDelta',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}