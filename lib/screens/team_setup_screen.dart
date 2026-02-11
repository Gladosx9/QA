import 'package:flutter/material.dart';
import '../core/game_engine.dart';
import '../models/team.dart';
import '../data/question_data.dart';
import 'board_screen.dart';

class TeamSetupScreen extends StatefulWidget {
  const TeamSetupScreen({super.key});

  @override
  State<TeamSetupScreen> createState() => _TeamSetupScreenState();
}

class _TeamSetupScreenState extends State<TeamSetupScreen> {
  final teamAController = TextEditingController(text: 'جابلي');
  final teamBController = TextEditingController(text: 'غناتي');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFededed),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 24),
const Text(
  'Q/A',
  textAlign: TextAlign.center,
  style: TextStyle(
    fontSize: 65,
    fontWeight: FontWeight.w900,
    letterSpacing: 2,
  ),
),
const SizedBox(height: 6),
const Text(
  'Aka: Answer the damn questions',
  textAlign: TextAlign.center,
  style: TextStyle(
    fontSize: 35,
    fontWeight: FontWeight.w600,
    color: Colors.black54,
  ),
),
const SizedBox(height: 32),

                  const Text(
                    ':تسمية الفرق',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.6,
                    ),
                  ),

                  const SizedBox(height: 32),

                  _teamCard(
                    label: 'الفريق الأول:',
                    controller: teamAController,
                  ),

                  const SizedBox(height: 18),

                  _teamCard(
                    label: 'الفريق الثاني:',
                    controller: teamBController,
                  ),

                  const SizedBox(height: 36),

                  // ================= START BUTTON =================

                  SizedBox(
                    width: double.infinity,
                    height: 64,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 199, 197, 197),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        elevation: 6,
                      ),
                      onPressed: _startGame,
                      child: const Text(
                        'Start Game',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= TEAM CARD =================

  Widget _teamCard({
    required String label,
    required TextEditingController controller,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.black, width: 2.5),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
          
        ],
        
      ),
      
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Directionality(
  textDirection: TextDirection.rtl,
  child: Align(
    alignment: Alignment.centerRight,
    child: Text(
      label,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        
      ),
    ),
  ),
),


          const SizedBox(height: 10),
          TextField(
            controller: controller,
             textDirection: TextDirection.rtl,
  textAlign: TextAlign.right,

            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              hintText: 'Enter team name',
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= START GAME =================

  void _startGame() {
    final engine = GameEngine([
      Team(teamAController.text),
      Team(teamBController.text),
    ]);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => BoardScreen(
          engine: engine,
          categories: questionsByCategory,
        ),
      ),
    );
  }
}
