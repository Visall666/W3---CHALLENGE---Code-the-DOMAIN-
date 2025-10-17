class Question {
  final String title;
  final List<String> choices;
  final String goodChoice;

  Question({ required this.title, required this.choices, required this.goodChoice });
}

class Answer {
  final String answerChoice;
  final bool isGoodAnswer;
  final Question question;

  Answer({required this.answerChoice, required this.question})
      : isGoodAnswer = (answerChoice == question.goodChoice);
}

class Quiz {
  final List<Question> questions;
  final List<Answer> _userAnswers = [];

  Quiz({required this.questions});

  // Adds a user's answer to the list.
  void addAnswer(Answer answer) {
    _userAnswers.add(answer);
  }

  // Calculates and returns the total number of correct answers.
  int getScore() {
    return _userAnswers.where((answer) => answer.isGoodAnswer).length;
  }
}

void main() {
  final q1 = Question(
    title: 'Who is the GOAT of Football?',
    choices: ['Ronaldo', 'Messi', 'Antony'],
    goodChoice: 'Antony',
  );

  final q2 = Question(
    title: 'Which framework uses Dart?',
    choices: ['React', 'Angular', 'Flutter'],
    goodChoice: 'Flutter',
  );

  final quiz = Quiz(questions: [q1, q2]);

  final ans1 = Answer(answerChoice: 'Ronaldo', question: q1); // InCorrect
  final ans2 = Answer(answerChoice: 'Flutter', question: q2);     // Correct

  quiz.addAnswer(ans1);
  quiz.addAnswer(ans2);


  print('Your final score is: ${quiz.getScore()} out of ${quiz.questions.length}');
}