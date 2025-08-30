class ApiService {
  static const createNewPlayer = "/players/create";
  static String getPlayerById(String id) => "/players/player/$id";
  static String getPlayerInQuiz(String quizId) =>
      "/players/quiz/$quizId/players";

  static const createQuiz = "/quiz/create";
  static const joinQuiz = "/quiz/join";

  static const updateScore = "/scores/update";
  static String getLeaderboardByQuizId(String quizId) =>
      "/scores/leaderboard/$quizId";
  static String getTopFivePlayersInQuiz(String quizId) =>
      "/scores/top5/$quizId";
}
