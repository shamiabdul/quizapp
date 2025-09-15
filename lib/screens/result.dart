import 'package:flutter/material.dart';
import 'package:quczapp/screens/quiz.dart';



class Result extends StatelessWidget {
  final int score;
  final int totalQuestions;

  Result({required this.score, required this.totalQuestions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: Text('Results',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 30),),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Your Score: $score/$totalQuestions',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => QuizPg()),
                );
              },
              child: Text('Restart Quiz',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 17),),
            ),
          ],
        ),
      ),
    );
  }
}