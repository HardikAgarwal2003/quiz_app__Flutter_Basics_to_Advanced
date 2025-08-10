// quiz.dart is the parent widget for start_screen.dart and questions_screen.dart

import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/result_screen.dart';
import 'package:quiz_app/start_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  // Widget? activeScreen;
  // @override
  // void initState() {
  //   super.initState();
  //   activeScreen = StartScreen(switchScreen);
  // }
  // OR
  var activeScreen = "start-screen";

  void switchScreen() {
    setState(() {
      activeScreen = "questions-screen";
    });
  }

  List<String> selectedOptions = [];

  void chooseOptions(String option) {
    selectedOptions.add(option);
    if (selectedOptions.length == questions.length) {
      setState(() {
        // selectedOptions = [];
        activeScreen = "result-screen";
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedOptions = [];
      activeScreen = 'questions-screen';
    });
  }

  @override
  Widget build(context) {
    Widget screenWidget = StartScreen(switchScreen);
    if (activeScreen == "questions-screen") {
      screenWidget = QuestionScreen(chooseOptions);
    }
    if (activeScreen == "result-screen") {
      screenWidget = ResultScreen(chosenOption: selectedOptions, onRestart: restartQuiz);
    }
    return Scaffold(
      // body: activeScreen
      // OR
      body: screenWidget,
    );
  }
}
