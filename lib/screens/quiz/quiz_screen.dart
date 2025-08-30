// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/core/services/toast_service.dart';
import 'package:quiz/providers/player.provider.dart';
import 'package:quiz/providers/quiz.provider.dart';
import 'package:quiz/providers/socket.provider.dart';
import 'package:quiz/routes/app_routes.dart';
import 'package:quiz/models/question.model.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestion = 0;
  int? _selectedOption;

  void nextQuestion(
    QuizProvider quizProvider,
    SocketProvider socketProvider,
    PlayerProvider playerProvider,
  ) {
    if (_selectedOption != null) {
      final question = quizProvider.questions[_currentQuestion];

      final selectedAnswer = question.options.keys.elementAt(_selectedOption!);

      if (playerProvider.isAnonymous) {
        if (selectedAnswer == question.correctAnswer) {
          playerProvider.incrementScore();
        }
      } else {
        if (selectedAnswer == question.correctAnswer) {
          socketProvider.updateScore(
            quizProvider.quiz!.quizId,
            playerProvider.player!.id,
            1,
          );
          socketProvider.incrementScore(playerProvider.player!.id, 1);
        }
      }
    }

    if (_currentQuestion < quizProvider.questions.length - 1) {
      setState(() {
        _selectedOption = null;
        _currentQuestion++;
      });
    } else {
      Navigator.pushNamed(context, AppRoutes.leaderBoard);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ToastService.instance.success(context, "Welcome to Quiz Arena");
    });
  }

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);
    final socketProvider = Provider.of<SocketProvider>(context);

    if (quizProvider.questions.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final Question question = quizProvider.questions[_currentQuestion];

    final topPlayers = socketProvider.leaderboard.take(5).toList();
    final isAnonymous = context.read<PlayerProvider>().isAnonymous;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1C),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isAnonymous && topPlayers.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.only(left: 2, bottom: 8),
                  child: Text(
                    "Top 5 Players",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 3, 241, 150),
                    ),
                  ),
                ),
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: topPlayers.length,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemBuilder: (context, index) {
                      final player = topPlayers[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withOpacity(0.10),
                              Colors.white.withOpacity(0.03),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: Colors.cyanAccent.withOpacity(0.25),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 9,
                              backgroundColor: index == 0
                                  ? Colors.amberAccent
                                  : Colors.tealAccent,
                              child: Text(
                                "${index + 1}",
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              player['name'] ?? "Player",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 14),
              ],

              LinearProgressIndicator(
                value: (_currentQuestion + 1) / quizProvider.questions.length,
                backgroundColor: Colors.white12,
                valueColor: AlwaysStoppedAnimation(Colors.cyanAccent.shade400),
                minHeight: 6,
                borderRadius: BorderRadius.circular(10),
              ),

              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0.08),
                      Colors.white.withOpacity(0.03),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.cyanAccent.withOpacity(0.3)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  question.title,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Expanded(
                child: ListView.builder(
                  itemCount: question.options.length,
                  itemBuilder: (context, index) {
                    final optionKey = question.options.keys.elementAt(index);
                    final optionValue = question.options[optionKey];
                    final isSelected = _selectedOption == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedOption = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: isSelected
                              ? Colors.cyanAccent.withOpacity(0.2)
                              : Colors.white.withOpacity(0.05),
                          border: Border.all(
                            color: isSelected
                                ? Colors.cyanAccent
                                : Colors.white24,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isSelected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: isSelected
                                  ? Colors.cyanAccent
                                  : Colors.white54,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                optionValue!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedOption == null
                      ? null
                      : () => nextQuestion(
                          quizProvider,
                          context.read<SocketProvider>(),
                          context.read<PlayerProvider>(),
                        ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyanAccent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    _currentQuestion == quizProvider.questions.length - 1
                        ? "Finish"
                        : "Next",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
