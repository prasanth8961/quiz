import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:quiz/core/constants/colors.dart';
import 'package:quiz/core/constants/height_width.dart';
import 'package:quiz/core/services/toast_service.dart';
import 'package:quiz/providers/quiz.provider.dart';
import 'package:quiz/screens/quiz/Helper%20widgets/create_room_appbar.dart';
import '../Helper widgets/category_picker.dart';
import '../Helper widgets/create_quiz_button.dart';
import '../Helper widgets/question_count_field.dart';
import '../Helper widgets/start_time_field.dart';

class CreateQuizScreen extends StatefulWidget {
  const CreateQuizScreen({super.key});

  @override
  State<CreateQuizScreen> createState() => _CreateQuizScreenState();
}

class _CreateQuizScreenState extends State<CreateQuizScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _questionsController = TextEditingController();
  final FocusNode _dummyFocusNode = FocusNode();

  DateTime? startTime;
  int numberOfQuestions = 10;

  final allCategories = [
    'Science',
    'Math',
    'Geography',
    'Literature',
    'Art',
    'Technology',
    'Sports',
    'Food',
  ];

  final ValueNotifier<List<String>> categoriesNotifier = ValueNotifier([]);

  @override
  void dispose() {
    _questionsController.dispose();
    categoriesNotifier.dispose();
    _dummyFocusNode.dispose();
    super.dispose();
  }

  Future<void> _handleCreateQuiz(QuizProvider quizProvider) async {
    final categories = categoriesNotifier.value;

    if (categories.isEmpty) {
      ToastService.instance.warning(context, "Select at least one category.");
      return;
    }
    if (numberOfQuestions <= 0 || numberOfQuestions > 60) {
      ToastService.instance.warning(
        context,
        "Enter valid number of questions.",
      );
      return;
    }
    if (startTime == null || startTime!.isBefore(DateTime.now())) {
      ToastService.instance.warning(context, "Pick a valid future start time.");
      return;
    }

    SystemChannels.textInput.invokeMethod('TextInput.hide');

    try {
      final key = await quizProvider.createQuiz(
        startTime!.toUtc().toIso8601String(),
        numberOfQuestions,
        categories,
      );

      await Clipboard.setData(ClipboardData(text: key));

      if (!mounted) return;
      ToastService.instance.success(
        context,
        "Quiz created successfully! Key copied to clipboard.",
      );

      // Reset form
      categoriesNotifier.value = [];
      _formKey.currentState?.reset();
      _questionsController.clear();
      setState(() {
        startTime = null;
      });
    } catch (e) {
      if (!mounted) return;
      ToastService.instance.error(context, "Failed to create quiz");
    }
  }

  Future<void> _pickDateTime(BuildContext context) async {
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(minutes: 5)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.teal,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            dialogTheme: DialogThemeData(backgroundColor: Colors.white),
          ),
          child: child!,
        );
      },
    );
    if (date == null || !context.mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now.add(const Duration(minutes: 5))),
      helpText: "Select Quiz Start Time",
    );
    if (time == null) return;

    final selectedDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    if (selectedDateTime.isBefore(now)) {
      if (!context.mounted) return;
      ToastService.instance.warning(
        context,
        "The start time must be in the future.",
      );
      return;
    }

    setState(() => startTime = selectedDateTime);
    if (!context.mounted) return;
    FocusScope.of(context).requestFocus(_dummyFocusNode);
  }

  String _formatStart(DateTime dt) {
    String two(int n) => n.toString().padLeft(2, '0');
    final h24 = dt.hour;
    final period = h24 >= 12 ? 'PM' : 'AM';
    final h12 = (h24 % 12 == 0) ? 12 : (h24 % 12);
    final time = '${two(h12)}:${two(dt.minute)}:${two(dt.second)} $period';
    final date = '${two(dt.day)}-${two(dt.month)}-${dt.year}';
    return '$time  -  $date';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CreateRoomAppBar(),
            Padding(
              padding: const EdgeInsets.only(
                left: 10,
                right: 10,
                top: 15,
                bottom: 5,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text("Pick Categories", style: _headingStyle),
                  const SizedBox(height: 10),

                  CategoryPicker(
                    allCategories: allCategories,
                    categoriesNotifier: categoriesNotifier,
                  ),

                  SizedBox(height: height(0.05, context)),

                  QuestionCountField(
                    controller: _questionsController,
                    onChanged: (value) => numberOfQuestions = value,
                  ),

                  const SizedBox(height: 12),

                  const Text("Starting time", style: _headingStyle),

                  const SizedBox(height: 8),

                  StartTimeField(
                    value: startTime,
                    onTap: () => _pickDateTime(context),
                    formatter: _formatStart,
                  ),

                  SizedBox(height: height(0.06, context)),

                  Consumer<QuizProvider>(
                    builder: (context, provider, _) {
                      return CreateQuizButton(
                        isLoading: provider.isLoading,
                        onTap: () => _handleCreateQuiz(provider),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const _headingStyle = TextStyle(
  fontWeight: FontWeight.bold,
  fontSize: 16,
  color: AppColors.textColor,
);
