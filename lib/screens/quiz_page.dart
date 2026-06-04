import 'package:flutter/material.dart';
import '../data/app_data.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestionIndex = 0;
  int score = 0;
  List<bool> userAnswersCorrectness = [];

  void _answerQuestion(String selectedOption) {
    bool isCorrect = selectedOption == AppData.quizQuestions[currentQuestionIndex].correctAnswer;
    userAnswersCorrectness.add(isCorrect);
    if (isCorrect) score += 10; // 10 soal * 10 poin = 100

    if (currentQuestionIndex < AppData.quizQuestions.length - 1) {
      setState(() { currentQuestionIndex++; });
    } else {
      // Pindah ke Halaman Hasil
      Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (context) => QuizResultPage(score: score, correctness: userAnswersCorrectness)
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = AppData.quizQuestions[currentQuestionIndex];
    return Scaffold(
      appBar: AppBar(title: const Text('Kuis Kuliner Jogja')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('SOAL ${currentQuestionIndex + 1}/10', style: const TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold)), //
            const SizedBox(height: 16),
            Text(question.question, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Spacer(),
            ...question.options.map((option) => Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black87,
                  side: BorderSide(color: Colors.grey.shade300),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _answerQuestion(option),
                child: Text(option, style: const TextStyle(fontSize: 16)),
              ),
            )),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

// HALAMAN HASIL KUIS
class QuizResultPage extends StatelessWidget {
  final int score;
  final List<bool> correctness;

  const QuizResultPage({super.key, required this.score, required this.correctness});

  @override
  Widget build(BuildContext context) {
    int correctCount = correctness.where((c) => c).length;
    int wrongCount = correctness.length - correctCount;

    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('JogjaCulina', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 32),
            Text('$score/100', style: const TextStyle(color: Colors.white, fontSize: 64, fontWeight: FontWeight.bold)), //
            const Text('Warm & Tasty!', style: TextStyle(color: Colors.white, fontSize: 24)), //
            const Padding(
              padding: EdgeInsets.all(24.0),
              child: Text('Selamat! Kamu hampir menjadi pakar kuliner sejati di Yogyakarta. Teruslah bereksplorasi!', //
                textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildStatBox('Benar', '$correctCount/10', Colors.green), //
                const SizedBox(width: 16),
                _buildStatBox('Salah', '$wrongCount/10', Colors.red), //
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.deepOrange),
              onPressed: () => Navigator.pop(context), // Kembali ke awal
              child: const Text('Kembali ke Home'), //
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
        ],
      ),
    );
  }
}