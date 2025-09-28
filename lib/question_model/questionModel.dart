class Question{
  final String title;
  final List answers;
  Question({required this.title,required this.answers});

}

class Answers{
  final String title;
  final bool isCorrect;
  Answers({required this.title,required this.isCorrect});
}

//global list
List<Question> questions=[
  Question(title: 'Who is owner of the flutter ?',
      answers: [
        Answers(title: 'Google', isCorrect: true),
        Answers(title: 'Apple', isCorrect: false),
        Answers(title: 'Microsoft', isCorrect: false),
        Answers(title: 'Facebook', isCorrect: false),
      ]),

  Question(title: 'Who is the founder of the facebook ?',
      answers: [
        Answers(title: 'Mark Zuckerberg', isCorrect: true),
        Answers(title: 'Steve Jobs', isCorrect: false),
        Answers(title: 'Bill Gates', isCorrect: false),
        Answers(title: 'Larry Page', isCorrect: false),
      ]),

  Question(title: 'What is the capital of India ?',
      answers: [
        Answers(title: 'Delhi', isCorrect: true),
        Answers(title: 'Mumbai', isCorrect: false),
        Answers(title: 'Chennai', isCorrect: false),
        Answers(title: 'Kolkata', isCorrect: false),
      ]),


  Question(title: 'What is the largest ocean on Earth?',
      answers: [
        Answers(title: 'Indian Ocean', isCorrect: false),
        Answers(title: 'Pacific Ocean', isCorrect: true),
        Answers(title: 'Arctic Ocean', isCorrect: false),
        Answers(title: 'Atlantic Ocean', isCorrect: false),
      ]),

  Question(title: 'What is the largest mammal in the world?',
      answers: [
        Answers(title: 'Elephant', isCorrect: false),
        Answers(title: 'Giraffe', isCorrect: false),
        Answers(title: 'Hippopotamus', isCorrect: false),
        Answers(title: 'Blue Whale', isCorrect: true),
      ]),

  Question(title: 'What is the capital city of Japan?',
      answers: [
        Answers(title: 'Beijing', isCorrect: false),
        Answers(title: 'Seoul', isCorrect: false),
        Answers(title: 'Tokyo', isCorrect: true),
        Answers(title: 'Bangkok', isCorrect: false),
      ]),



];