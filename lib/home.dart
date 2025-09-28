import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:quiz_app/question_model/questionModel.dart';
import 'package:quiz_app/result_screen.dart';

class HomeScreen extends StatefulWidget{
  @override
  State<HomeScreen> createState() => _HomeScreenState();

}
class _HomeScreenState extends State<HomeScreen> {

  int index=0;
  bool isSelected=false;
  Answers? selectedAnswer ;
  bool isAnswered = false;
  int score=0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text('Simple Quiz App',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),),

            Row(
              children: [
                Text('Question ${index+1}/${questions.length}',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: (index + 1) / questions.length, // progress ratio
                  minHeight: 10,
                  backgroundColor: Colors.white,        // bar background
                  color: Colors.green,                  // bar color
                ),
              ),
            ),
            SizedBox(height: 2,),

            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(questions[index].title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold

                    ),),

                ),

                Positioned(
                  left: -60,
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.black,
                  ),
                ),
                Positioned(
                  right: -60,
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.black,
                  ),
                ),

                Positioned(
                  top: -40,
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.check,
                      color: Colors.green,
                      size: 60,),
                  ),
                )
              ],
            ),
            for(var i=0;i<questions[index].answers.length;i++)
              answerButton(questions[index].answers[i]),
            nextButton(),
          ],
        ),
      ),
    );
  }
  Widget answerButton(Answers ans) {
    bool isSelected = ans == selectedAnswer;

    Color getColor() {
      if (!isSelected) {
        return Colors.white;
      } else if (ans.isCorrect) {
        return Colors.green;
      } else if (isSelected && !ans.isCorrect) {
        return Colors.red;
      } else {
        return Colors.white;
      }
    }

    return AbsorbPointer( // prevent clicks when answered
      absorbing: selectedAnswer != null, // block all after first click
      child: MaterialButton(
        minWidth: 200,
        height: 60,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color: getColor(),
        onPressed: () {
          setState(() {
            selectedAnswer = ans; // save clicked answer
          });
        },
        child: Text(
          ans.title,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }


  nextButton(){
    bool isLastQuestion = false;
    if(index==questions.length-1){
      isLastQuestion=true;
    }
    return MaterialButton(
      minWidth: 300,
      height: 70,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white,
      onPressed: () {
        if(selectedAnswer!.isCorrect){
          score++;
        }
        if(isLastQuestion){
         /* showDialog(
            barrierDismissible: false,
              context: context,
              builder: (_){
            return AlertDialog(
              title: score>questions.length*0.6
                  ?Text('Passed  \nScore is $score' ,textAlign: TextAlign.center)
                  :Text('Failed  \nScore is $score',textAlign: TextAlign.center),
              content: ElevatedButton(onPressed: (){
                setState(() {
                  score=0;
                  index=0;
                  selectedAnswer=null;
                  isLastQuestion=false;
                  isSelected=false;
                  Navigator.pop(context);
                });
              },
                  child: Text('Restart')),
            );
              });  */

          Navigator.push(context, MaterialPageRoute(builder: (context)=>ResultScreen(score: score, totalQuestions: questions.length)));
        }
        else{
          setState(() {
            index++;
            isSelected=false;
            selectedAnswer=null;

          });
        }

      },

      child: Text(isLastQuestion?'Submit' : "Next",
        style: TextStyle(fontSize: 30),),
    );
  }



}
