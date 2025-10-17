import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/api_provider.dart';
import '../data/quiz_remote_datasource.dart';
import '../domain/quiz.dart';

final quizRemoteDSProvider = Provider<QuizRemoteDataSource>(
  (ref) => QuizRemoteDataSource(ref.watch(dioProvider)),
);

final quizzesProvider = FutureProvider<List<Quiz>>((ref) async {
  return ref.watch(quizRemoteDSProvider).fetchQuizzes();
});
