import 'package:flutter/material.dart';
import '../core/game_engine.dart';
import '../models/team.dart';
import '../models/question.dart';
import 'question_screen.dart';

class BoardScreen extends StatefulWidget {
  final GameEngine engine;
  final Map<String, Map<int, List<Question>>> categories;

  const BoardScreen({
    super.key,
    required this.engine,
    required this.categories,
  });

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen> {
  static const double columnWidth = 150;

  @override
  Widget build(BuildContext context) {
    final names = widget.categories.keys.toList();
    final gridWidth = columnWidth * names.length + _separatorWidth();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 237, 237, 237),
      body: SafeArea(
        child: SingleChildScrollView(
          // ← only real change: allows vertical scrolling
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 12),

                // ================= HEADER =================
                _combinedHeader(gridWidth),

                const SizedBox(height: 18),

                // ================= CATEGORY HEADERS =================
                SizedBox(
                  width: gridWidth,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (int i = 0; i < names.length; i++) ...[
                        _categoryTile(names[i]),
                        if (i == 2) _mediaSeparator(height: 60),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // ================= STYLISH HORIZONTAL SEPARATOR =================
                _horizontalSeparator(gridWidth),

                const SizedBox(height: 10),

                // ================= QUESTION GRID =================
                // We wrap it in another scroll view as safety (in case the column is very tall)
                SizedBox(
                  width: gridWidth,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (int i = 0; i < names.length; i++) ...[
                          _categoryColumn(names[i]),
                          if (i == 2) _mediaSeparator(),
                        ],
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 24,
                ), // small bottom padding so last row isn't right at edge
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= HEADER =================

  Widget _combinedHeader(double width) {
    final teamA = widget.engine.teams[0];
    final teamB = widget.engine.teams[1];
    final activeIndex = widget.engine.currentTeamIndex;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _teamBlock(teamA, activeIndex == 0),
          const Text(
            'Q / A',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          _teamBlock(teamB, activeIndex == 1),
        ],
      ),
    );
  }

  Widget _teamBlock(Team team, bool active) {
    return Container(
      width: 360,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: active ? Colors.green : Colors.black,
          width: active ? 5 : 3,
        ),
        boxShadow: active
            ? [
                BoxShadow(
                  color: Colors.green.withOpacity(0.6),
                  blurRadius: 18,
                  spreadRadius: 3,
                ),
              ]
            : [],
      ),
      child: Column(
        children: [
          Text(
            team.name,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            '${team.score}',
            style: const TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const Divider(),
          Row(
            children: [
              _perk('Double', team.doublePerk, Colors.green, 16),
              _divider(),
              _perk('Hand-over', team.handOverPerk, Colors.blue, 14),
              _divider(),
              _perk('Steal', team.stealPerk, Colors.red, 16),
            ],
          ),
        ],
      ),
    );
  }

  // ================= CATEGORIES =================

  Widget _categoryTile(String name) {
    return SizedBox(
      width: columnWidth,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.black, width: 3),
        ),
        child: Center(
          child: Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _categoryColumn(String category) {
    return SizedBox(
      width: columnWidth,
      child: Column(
        children: [
          for (final p in [100, 200, 500])
            for (int i = 0; i < 3; i++)
              _tile(p, widget.categories[category]![p]![i]),
        ],
      ),
    );
  }

  Widget _tile(int points, Question q) {
    final color = points == 100
        ? Colors.grey.shade400
        : points == 200
        ? Colors.blue.shade300
        : Colors.red.shade300;

    return Padding(
      padding: const EdgeInsets.all(6),
      child: GestureDetector(
        onTap: q.isDisabled
            ? null
            : () async {
                await Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (_, __, ___) =>
                        QuestionScreen(question: q, engine: widget.engine),
                    transitionsBuilder: (_, animation, __, child) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    transitionDuration: const Duration(milliseconds: 350),
                  ),
                );

                setState(() {});

                if (_allQuestionsFinished()) {
                  _showWinnerDialog();
                }
              },
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 400),
          opacity: q.isDisabled ? 0.35 : 1.0,
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.black, width: 2.5),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Center(
              child: Text(
                q.isDisabled ? '' : '${q.currentPoints}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= SMALL PARTS =================

  Widget _perk(String label, int val, Color c, double fs) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fs, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.transparent,
              border: Border.all(color: Colors.black, width: 2),
            ),
            alignment: Alignment.center,
            child: Text(
              '$val',
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(height: 48, width: 1.5, color: Colors.black);

  // ================= SEPARATORS =================

  Widget _mediaSeparator({double height = 420}) {
    return Container(
      width: 6,
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.blueAccent.withOpacity(0.6),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  Widget _horizontalSeparator(double width) {
    return Container(
      width: width,
      height: 6,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Colors.transparent,
            Colors.blueAccent.withOpacity(0.6),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  double _separatorWidth() => 30;

  void _showWinnerDialog() {
    final teams = List<Team>.from(widget.engine.teams);
    teams.sort((a, b) => b.score.compareTo(a.score));

    final topScore = teams.first.score;
    final winners = teams.where((t) => t.score == topScore).toList();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          '🏆 Winner',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (winners.length == 1)
              Text(
                winners.first.name,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                ),
              )
            else
              const Text(
                'It’s a Tie!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
              ),
            const SizedBox(height: 10),
            Text(
              'Score: $topScore',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }

  bool _allQuestionsFinished() {
    return widget.categories.values.every(
      (levels) => levels.values.every((qs) => qs.every((q) => q.isDisabled)),
    );
  }
}
