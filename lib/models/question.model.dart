class Question {
  final String id;
  final String title;
  final Map<String, String> options;
  final String correctAnswer;
  final String category;
  final DateTime createdAt;

  Question({
    required this.id,
    required this.title,
    required this.options,
    required this.correctAnswer,
    required this.category,
    required this.createdAt,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      title: json['title'],
      options: Map<String, String>.from(json['options']),
      correctAnswer: json['correctAnswer'],
      category: json['category'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'options': options,
      'correctAnswer': correctAnswer,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
