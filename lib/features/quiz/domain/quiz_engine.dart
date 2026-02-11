class QuizEngine {
  static const int correctMarks = 10;
  static const int skipPenalty = 5;
  static const int totalLives = 3;

  static int correctScore(int current) => current + correctMarks;

  static int skipScore(int current) {
    final updated = current - skipPenalty;
    return updated < 0 ? 0 : updated;
  }

  static int wrongLife(int lives) {
    final updated = lives - 1;
    return updated < 0 ? 0 : updated;
  }
}
