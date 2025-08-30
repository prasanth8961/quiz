import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/providers/player.provider.dart';
import 'package:quiz/providers/quiz.provider.dart';
import 'package:quiz/providers/socket.provider.dart';
import 'package:quiz/screens/leaderboard/leaderboard_screen.dart';
import 'package:quiz/screens/quiz/lobby_screen.dart';
import 'package:quiz/screens/quiz/quiz_screen.dart';
import 'package:quiz/screens/quiz/create/create_quiz_screen.dart';
import 'package:quiz/screens/quiz/join/join_quiz_screen.dart';
import 'package:quiz/screens/home/home_screen.dart';
import 'package:quiz/routes/app_routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PlayerProvider()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_) => SocketProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.home,
        routes: {
          AppRoutes.home: (context) => const HomeScreen(),
          AppRoutes.createRoom: (context) => const CreateQuizScreen(),
          AppRoutes.enterRoom: (context) => const EnterRoomScreen(),
          AppRoutes.lobbyScreen: (context) => const LobbyScreen(),
          AppRoutes.quizScreen: (context) => const QuizScreen(),
          AppRoutes.leaderBoard: (context) => const LeaderboardScreen(),
        },
      ),
    );
  }
}
