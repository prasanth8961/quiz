// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/core/constants/colors.dart';
import 'package:quiz/core/constants/height_width.dart';
import 'package:flutter/services.dart';
import 'package:quiz/providers/quiz.provider.dart';
import 'package:quiz/core/services/toast_service.dart';

class CreateRoomAppBar extends StatelessWidget {
  const CreateRoomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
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
            margin: EdgeInsets.only(top: 25),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(color: Colors.transparent),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    color: AppColors.textColor,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),

                const Text(
                  "Create Quiz Arena",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: AppColors.textColor,
                  ),
                ),

                IconButton(
                  icon: const Icon(Icons.key, color: AppColors.textColor),
                  onPressed: () async {
                    final keys = context.read<QuizProvider>().quizRoomKeys;

                    if (keys.isEmpty) {
                      ToastService.instance.warning(
                        context,
                        "No room keys found.",
                      );
                      return;
                    }
                    showMenu(
                      context: context,
                      position: const RelativeRect.fromLTRB(100, 80, 0, 0),
                      items: keys.reversed.map((key) {
                        return PopupMenuItem<String>(
                          value: key,
                          child: Text(key),
                        );
                      }).toList(),
                    ).then((selectedKey) {
                      if (selectedKey != null) {
                        Clipboard.setData(ClipboardData(text: selectedKey));
                        ToastService.instance.info(
                          context,
                          'Key "$selectedKey" copied to clipboard',
                        );
                      }
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
