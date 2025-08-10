class QuizQuestions {
  const QuizQuestions(this.question, this.options);

  final String question;
  final List<String> options;

  List<String> getShuffledOptions() {
    final copyOfOptions = List.of(
      options,
    ); // using .of() to create a copy of the options list
    copyOfOptions.shuffle();
    return copyOfOptions;
  }
}
