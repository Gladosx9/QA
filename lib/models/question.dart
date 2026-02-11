import '../data/media_content.dart';

enum QuestionType {
  multipleChoice,
  mediaJudge,
}

class Question {
  final QuestionType type;
  final String text;
  final List<String> options;
  final String answer;
  final String? correctAnswer;
  final int basePoints;
  final MediaContent? media;

  int wrongAttempts = 0;
  bool answeredCorrectly = false;

  Question.multipleChoice({
    required this.text,
    required this.options,
    required this.answer,
    required this.basePoints,
    this.media,
  })  : type = QuestionType.multipleChoice,
        correctAnswer = null;

  Question.mediaJudge({
    required this.text,
    required this.basePoints,
    required this.correctAnswer,
    required this.media,
  })  : type = QuestionType.mediaJudge,
        options = const [],
        answer = '';

  /// 🔹 CURRENT VALUE BASED ON WRONG ATTEMPTS
  int get currentPoints {
    if (wrongAttempts == 1) {
      return basePoints ~/ 2;
    }
    return basePoints;
  }

  bool get isDisabled => answeredCorrectly || wrongAttempts >= 2;

  void markWrong() {
    wrongAttempts++;
  }
void resetValue() {
  wrongAttempts = 0;
}

}