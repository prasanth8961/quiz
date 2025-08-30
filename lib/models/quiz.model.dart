class Quiz {
  final String quizId;
  final String roomKey;
  final DateTime startingAt;

  Quiz({required this.quizId, required this.roomKey, required this.startingAt});

  factory Quiz.fromJson(Map<String, dynamic> json) {
    return Quiz(
      quizId: json['quizId'],
      roomKey: json['roomKey'],
      startingAt: DateTime.parse(json['startingAt']).toLocal(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'quizId': quizId,
      'roomKey': roomKey,
      'startingAt': startingAt.toIso8601String(),
    };
  }
}
