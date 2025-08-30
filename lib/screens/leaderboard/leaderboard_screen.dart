// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/core/constants/colors.dart';
import 'package:quiz/core/constants/height_width.dart';
import 'package:quiz/providers/player.provider.dart';
import 'package:quiz/providers/quiz.provider.dart';
import 'package:quiz/providers/socket.provider.dart';
import '../../routes/app_routes.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  @override
  Widget build(BuildContext context) {
    final playerProvider = context.watch<PlayerProvider>();
    final quizProvider = context.watch<QuizProvider>();
    final socketProvider = context.watch<SocketProvider>();

    final player = playerProvider.player!;
    final isAnonymous = playerProvider.isAnonymous;
    final totalQuestions = quizProvider.questions.length;

    final currentPlayer = {
      "name": player.name,
      "playerId": player.id,
      "totalScore": player.totalScore,
    };

    final leaderboard =
        isAnonymous
              ? []
              : List<Map<String, dynamic>>.from(socketProvider.leaderboard)
          ..sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));

    int myRank = 0;
    if (!isAnonymous) {
      myRank =
          leaderboard.indexWhere(
            (p) => p['playerId'] == currentPlayer['playerId'],
          ) +
          1;
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 10, 33, 32),
      body: Column(
        children: [
          // Header
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                width: width(1.0, context),
                height: height(0.12, context),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  gradient: LinearGradient(
                    colors: [
                      AppColors.textColor.withOpacity(0.4),
                      AppColors.textColor.withOpacity(0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                child: Container(
                  height: 60,
                  margin: const EdgeInsets.only(top: 25),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.textColor,
                        ),
                        onPressed: () {
                          playerProvider.clearScore();
                          quizProvider.clearQuiz();
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRoutes.home,
                            (route) => false,
                          );
                        },
                      ),
                      const Text(
                        "Leaderboard",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: AppColors.textColor,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.more_vert,
                          color: AppColors.textColor,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          if (!isAnonymous && myRank > 0)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.tealAccent, width: 2),
              ),
              child: Text(
                "You are ranked #$myRank",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.cyanAccent,
                ),
              ),
            ),

          if (isAnonymous)
            Container(
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.tealAccent.withOpacity(0.5),
                  width: 1.2,
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.tealAccent,
                    child: const Text(
                      "1",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      player.name,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.yellow,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "${player.totalScore} / $totalQuestions",
                    style: const TextStyle(
                      color: Colors.yellowAccent,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: leaderboard.length,
                itemBuilder: (context, index) {
                  final player = leaderboard[index];
                  final isMe = player['playerId'] == currentPlayer['playerId'];

                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isMe
                            ? [Colors.greenAccent.withOpacity(0.3), Colors.teal]
                            : [
                                Colors.blueAccent.withOpacity(0.2),
                                Colors.cyanAccent.withOpacity(0.05),
                              ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isMe
                            ? Colors.greenAccent
                            : Colors.cyanAccent.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: index == 0
                              ? Colors.amberAccent
                              : index == 1
                              ? Colors.grey
                              : index == 2
                              ? Colors.brown
                              : Colors.tealAccent,
                          child: Text(
                            "${index + 1}",
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            player["name"],
                            style: TextStyle(
                              color: isMe ? Colors.yellow : Colors.white,
                              fontSize: 14,
                              fontWeight: isMe
                                  ? FontWeight.bold
                                  : FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          "${player["score"]} / $totalQuestions",
                          style: TextStyle(
                            color: isMe
                                ? Colors.yellowAccent
                                : Colors.cyanAccent,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
