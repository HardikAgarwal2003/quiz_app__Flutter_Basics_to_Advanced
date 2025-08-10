import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(context) {
    return Container(
      color: Color.fromARGB(400, 0, 0, 252),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Opacity(    // to make it bit transparent...
            //   opacity: 0.8,
            //   child: Image.asset('assets/images/quiz-logo.png', width: 250),
            // ),
            Image.asset(
              'assets/images/quiz-logo.png',
              width: 250,
              color: Color.fromARGB(255, 255, 255, 255), // here change first value between 0-255 to change its transparency.
            ),
            const SizedBox(height: 30),
            const Text(
              'Learn Flutter the fun way',
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 30),
            OutlinedButton.icon(
              // onPressed: () {
              //   startQuiz();
              // },
              // OR
              onPressed: startQuiz,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Color.fromARGB(80, 0, 0, 255),
              ),
              icon: const Icon(Icons.arrow_right_alt),
              label: const Text("Start Quiz"),
            ),
          ],
        ),
      ),
    );
  }
}
