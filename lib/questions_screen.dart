import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/options_button.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen(this.onSelectOption, {super.key});

  final void Function(String answer) onSelectOption;

  @override
  State<QuestionScreen> createState() {
    return _QuestionScreenState();
  }
}

class _QuestionScreenState extends State<QuestionScreen> {
  var currentQuestionIndex = 0;

  void answerQuestion(String selectedOption) {
    widget.onSelectOption(selectedOption);
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(context) {
    final currentQuestion = questions[currentQuestionIndex];
    return Container(
      color: const Color.fromARGB(220, 0, 0, 255),
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                currentQuestion.question,
                // style: TextStyle(
                //   color: Colors.white,
                //   fontSize: 22,
                //   fontWeight: FontWeight.w600,
                //   decoration: TextDecoration.none,
                // ),
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ...currentQuestion.getShuffledOptions().map((option) {
                return OptionsButton(option, () {
                  answerQuestion(option);
                });
              }),
              // Option 1...
              // OptionsButton(currentQuestion.options[0], () {}),
              // const SizedBox(height: 10),
              // // Option 2...
              // OptionsButton(currentQuestion.options[1], () {}),
              // const SizedBox(height: 10),
              // // Option 3...
              // OptionsButton(currentQuestion.options[2], () {}),
              // const SizedBox(height: 10),
              // // Option 4...
              // OptionsButton(currentQuestion.options[3], () {}),
            ],
          ),
        ),
      ),
    );
  }
}
