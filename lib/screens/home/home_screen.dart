import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/providers/player.provider.dart';
import 'package:quiz/routes/app_routes.dart';
import 'Helper widgets/app_title.dart';
import 'Helper widgets/quiz_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  Future<void> _initPlayer() async {
    await context.read<PlayerProvider>().createNewPlayer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppTitle(),
              const SizedBox(height: 20),
              QuizButton(
                text: "Create Quiz",
                onTap: () => Navigator.pushNamed(context, AppRoutes.createRoom),
              ),
              const SizedBox(height: 15),
              QuizButton(
                text: "Enter Quiz",
                onTap: () => Navigator.pushNamed(context, AppRoutes.enterRoom),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
