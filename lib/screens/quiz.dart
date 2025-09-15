import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:quczapp/screens/result.dart';


void main(){
  runApp(MaterialApp(home: QuizPg(),));
}
class QuizPg extends StatefulWidget {
  @override
  _QuizPgState createState() => _QuizPgState();
}

class _QuizPgState extends State<QuizPg> {
  List<dynamic> _questions = [];
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchQuestions();
  }

  Future<void> _fetchQuestions() async {
    final response = await http.get(Uri.parse(
        'https://opentdb.com/api.php?amount=10&type=multiple'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        _questions = data['results'];
        _isLoading = false;
      });
    } else {
      throw Exception('Failed to load questions');
    }
  }

  void _answerQuestion(String selectedAnswer) {
    final correctAnswer = _questions[_currentQuestionIndex]['correct_answer'];
    if (selectedAnswer == correctAnswer) {
      setState(() {
        _score++;
      });
    }

    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Result(
            score: _score,
            totalQuestions: _questions.length,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: Text('Quiz',style: TextStyle(color: Colors.black,fontSize: 30,fontWeight: FontWeight.bold),),
      ),
      body: _isLoading
          ? Center(
        child: CircularProgressIndicator(),
      )
          : Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Question ${_currentQuestionIndex + 1}/${_questions.length}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              _questions[_currentQuestionIndex]['question'],
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            ...(_questions[_currentQuestionIndex]['incorrect_answers']
            as List<dynamic>)
                .map((incorrectAnswer) {
              return AnswerButton(
                answer: incorrectAnswer,
                onPressed: () => _answerQuestion(incorrectAnswer),
              );
            }).toList(),
            AnswerButton(
              answer: _questions[_currentQuestionIndex]['correct_answer'],
              onPressed: () => _answerQuestion(
                  _questions[_currentQuestionIndex]['correct_answer']),
            ),
          ],
        ),
      ),
    );
  }
}

class AnswerButton extends StatelessWidget {
  final String answer;
  final VoidCallback onPressed;

  AnswerButton({required this.answer, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(
          answer,
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}