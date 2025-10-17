import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/quiz.dart';
import 'quiz_controller.dart';

class QuizScreen extends ConsumerWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncQuizzes = ref.watch(quizzesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Nigerian Meme Quiz')),
      body: asyncQuizzes.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data:
            (quizzes) => ListView.builder(
              itemCount: quizzes.length,
              itemBuilder: (_, index) => QuizCard(quiz: quizzes[index]),
            ),
      ),
    );
  }
}

class QuizCard extends StatefulWidget {
  final Quiz quiz;
  const QuizCard({super.key, required this.quiz});

  @override
  State<QuizCard> createState() => _QuizCardState();
}

class _QuizCardState extends State<QuizCard> {
  final _player = AudioPlayer();
  final _controller = TextEditingController();
  String? _message;

  void _play() => _player.play(UrlSource(widget.quiz.audio));

  void _check() {
    final correct =
        _controller.text.trim().toLowerCase() ==
        widget.quiz.answer.toLowerCase();
    setState(() => _message = correct ? 'Correct! 🎉' : 'Try again 😅');
  }

  @override
  void dispose() {
    _controller.dispose();
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              widget.quiz.text,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            IconButton(
              icon: const Icon(Icons.volume_up, size: 36),
              onPressed: _play,
            ),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'Who said it?'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _check, child: const Text('Submit')),
            if (_message != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(_message!, style: const TextStyle(fontSize: 18)),
              ),
          ],
        ),
      ),
    );
  }
}
