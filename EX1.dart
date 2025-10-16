class Question {
  final String title;
  final List<String> choices;
  final String goodChoice;

  Question(this.title, this.choices, this.goodChoice);
}

class Answer {
  final String answerChoice;
  final bool isGoodAnswer;
  final Question question;

  Answer({ this.answerChoice,  this.question})
      : isGoodAnswer = (answerChoice == question.goodChoice);
}

class Quiz {
  final List<Question> questions;
  final List<Answer> _userAnswers = [];

  Quiz({ this.questions});

  /// Adds a user's answer to the list.
  void addAnswer(Answer answer) {
    _userAnswers.add(answer);
  }

  /// Calculates and returns the total number of correct answers.
  int getScore() {
    return _userAnswers.where((answer) => answer.isGoodAnswer).length;
  }
}

void main() {
  final q1 = Question(
    title: 'What is the capital of Cambodia?',
    choices: ['Bangkok', 'Phnom Penh', 'Hanoi'],
    goodChoice: 'Phnom Penh',
  );

  final q2 = Question(
    title: 'Which framework uses Dart?',
    choices: ['React', 'Angular', 'Flutter'],
    goodChoice: 'Flutter',
  );

  final quiz = Quiz(questions: [q1, q2]);

  final ans1 = Answer(answerChoice: 'Phnom Penh', question: q1); // Correct
  final ans2 = Answer(answerChoice: 'React', question: q2);     // Incorrect

  quiz.addAnswer(ans1);
  quiz.addAnswer(ans2);


  print('Your final score is: ${quiz.getScore()} out of ${quiz.questions.length}');
}