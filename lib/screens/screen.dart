import 'package:flutter/material.dart';
import 'package:quczapp/screens/quiz.dart';

class hmme extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: Text('Quiz App',style: TextStyle(color: Colors.black,fontSize: 30,fontWeight: FontWeight.bold),),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => QuizPg()),
            );
          },
          child: Text('Start Quiz',style: TextStyle(color: Colors.black,fontSize: 17,fontWeight: FontWeight.bold),),
        ),
      ),
    );
  }
}