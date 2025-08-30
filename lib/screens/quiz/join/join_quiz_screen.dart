import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/core/constants/colors.dart';
import 'package:quiz/core/constants/height_width.dart';
import 'package:quiz/core/services/toast_service.dart';
import 'package:quiz/providers/player.provider.dart';
import 'package:quiz/providers/quiz.provider.dart';
import 'package:quiz/routes/app_routes.dart';

import '../Helper widgets/room_key_input_field.dart';

class EnterRoomScreen extends StatefulWidget {
  const EnterRoomScreen({super.key});

  @override
  State<EnterRoomScreen> createState() => _EnterRoomScreenState();
}

class _EnterRoomScreenState extends State<EnterRoomScreen> {
  final _formKey = GlobalKey<FormState>();
  final _keyController = TextEditingController();
  String? roomKey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                width: width(1.0, context),
                height: height(0.14, context),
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
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        "Join Quiz Arena",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: AppColors.textColor,
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 10),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Join with Room Key",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),

                    RoomKeyField(
                      controller: _keyController,
                      onSaved: (value) => roomKey = value,
                    ),

                    const SizedBox(height: 20),

                    GestureDetector(
                      onTap: () async {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();

                          final quizProvider = context.read<QuizProvider>();
                          final playerId = context
                              .read<PlayerProvider>()
                              .player!
                              .id;
                          final roomKey = _keyController.text.trim();

                          await quizProvider.joinQuizWithKey(playerId, roomKey);
                          if (!context.mounted) return;
                          final quiz = context.read<QuizProvider>().quiz;
                          if (quiz != null) {
                            final now = DateTime.now().toLocal();
                            final diff = quiz.startingAt.difference(now);

                            if (diff.isNegative && diff.inMinutes.abs() > 0) {
                              ToastService.instance.warning(
                                context,
                                "You’re too late, quiz already started!",
                              );
                            } else {
                              _keyController.clear();
                              context.read<PlayerProvider>().setPlayerType(
                                false,
                              );
                              Navigator.pushNamed(
                                context,
                                AppRoutes.lobbyScreen,
                              );
                            }
                          }
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        height: 52,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.textColor.withOpacity(0.4),
                              const Color.fromARGB(
                                255,
                                34,
                                216,
                                186,
                              ).withOpacity(0.5),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            "Enter Quiz",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: GestureDetector(
              onTap: () async {
                _keyController.clear();
                await context.read<QuizProvider>().joinQuizWithoutKey(
                  context.read<PlayerProvider>().player!.id,
                );
                if (!context.mounted) return;
                context.read<PlayerProvider>().setPlayerType(true);
                Navigator.pushNamed(context, AppRoutes.quizScreen);
              },
              child: Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Colors.teal, width: 1.5),
                ),
                child: const Center(
                  child: Text(
                    "Anonymous Join",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
