class Player {
  final String id;
  final String name;
  int totalScore;
  final DateTime createdAt;
  final List<dynamic> scores;

  Player({
    required this.id,
    required this.name,
    required this.totalScore,
    required this.createdAt,
    required this.scores,
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'] as String,
      name: json['name'] as String,
      totalScore: json['totalScore'] as int,
      createdAt: DateTime.parse(json['createdAt']),
      scores: json['scores'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "totalScore": totalScore,
      "createdAt": createdAt.toIso8601String(),
      "scores": scores,
    };
  }
}
