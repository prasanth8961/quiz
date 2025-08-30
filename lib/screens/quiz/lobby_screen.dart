// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/core/constants/colors.dart';
import 'package:quiz/core/constants/height_width.dart';
import 'package:quiz/core/constants/host.dart';
import 'package:quiz/providers/player.provider.dart';
import 'package:quiz/providers/quiz.provider.dart';
import 'package:quiz/providers/socket.provider.dart';
import 'package:quiz/routes/app_routes.dart';
import 'package:socket_io_client/socket_io_client.dart';

class LobbyScreen extends StatefulWidget {
  const LobbyScreen({super.key});

  @override
  State<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends State<LobbyScreen>
    with SingleTickerProviderStateMixin {
  late Timer _timer;
  late Duration _timeLeft;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();

    final quizProvider = context.read<QuizProvider>();
    final playerProvider = context.read<PlayerProvider>();
    final socketProvider = context.read<SocketProvider>();

    _timeLeft = quizProvider.quiz!.startingAt.difference(DateTime.now());

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final diff = quizProvider.quiz!.startingAt.toLocal().difference(
        DateTime.now(),
      );
      if (diff.isNegative) {
        timer.cancel();
        Navigator.pushReplacementNamed(context, AppRoutes.quizScreen);
      } else {
        setState(() => _timeLeft = diff);
      }
    });

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
      lowerBound: 0.9,
      upperBound: 1.1,
    )..repeat(reverse: true);

    if (!socketProvider.isConnected) {
      socketProvider.connect(baseUrl);
    }

    socketProvider.socket.onConnect((_) {
      socketProvider.joinRoom(
        playerProvider.player!.id,
        quizProvider.quiz!.quizId,
      );
    });

    if (socketProvider.isConnected) {
      socketProvider.joinRoom(
        playerProvider.player!.id,
        quizProvider.quiz!.quizId,
      );
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  String formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SocketProvider>(
      builder: (context, socketProvider, child) {
        final players = socketProvider.players;

        return Scaffold(
          body: Container(
            height: height(1.0, context),
            width: double.infinity,
            color: AppColors.background,
            child: Stack(
              children: [
                // Top header
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      width: double.infinity,
                      height: height(0.25, context),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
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
                      child: Padding(
                        padding: const EdgeInsets.only(top: 60, left: 20),
                        child: Text(
                          context.read<PlayerProvider>().player!.name,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w500,
                            color: Color.fromARGB(255, 3, 241, 150),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Countdown Glass Card
                Positioned(
                  top: height(0.17, context),
                  left: 15,
                  right: 15,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        width: double.infinity,
                        height: height(0.15, context),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(10),
                          ),
                          gradient: LinearGradient(
                            colors: [
                              const Color.fromARGB(
                                255,
                                68,
                                67,
                                67,
                              ).withOpacity(0.4),
                              const Color.fromARGB(
                                255,
                                83,
                                83,
                                83,
                              ).withOpacity(0.1),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Game starts in",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.cyanAccent,
                                ),
                              ),
                              const SizedBox(height: 5),
                              _timeLeft.inSeconds <= 10
                                  ? ScaleTransition(
                                      scale: _pulseController,
                                      child: ShaderMask(
                                        shaderCallback: (bounds) =>
                                            LinearGradient(
                                              colors: [
                                                AppColors.textColor.withOpacity(
                                                  0.9,
                                                ),
                                                AppColors.textColor.withOpacity(
                                                  0.4,
                                                ),
                                              ],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ).createShader(bounds),
                                        child: Text(
                                          formatDuration(_timeLeft),
                                          style: const TextStyle(
                                            fontSize: 50,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    )
                                  : ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                            colors: [
                                              AppColors.textColor.withOpacity(
                                                0.9,
                                              ),
                                              AppColors.textColor.withOpacity(
                                                0.4,
                                              ),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ).createShader(bounds),
                                      child: Text(
                                        formatDuration(_timeLeft),
                                        style: const TextStyle(
                                          fontSize: 50,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Players list
                Positioned(
                  top: height(0.35, context),
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Players",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              "${players.length} Connected",
                              style: const TextStyle(
                                color: Colors.cyanAccent,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: players.length,
                          itemBuilder: (context, index) {
                            final player = players[index];
                            return Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white.withOpacity(0.05),
                                border: Border.all(
                                  color: Colors.cyanAccent.withOpacity(0.2),
                                  width: 0.5,
                                ),
                              ),
                              child: ListTile(
                                dense: true,
                                minLeadingWidth: 30,
                                leading: CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Colors.tealAccent,
                                  child: Text(
                                    player['name'][0].toUpperCase(),
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  player['name'],
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                trailing: Icon(
                                  Icons.sports_esports,
                                  color: Colors.greenAccent.withOpacity(0.8),
                                  size: 12,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
