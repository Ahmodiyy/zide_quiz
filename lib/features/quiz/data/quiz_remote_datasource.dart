import 'package:dio/dio.dart';

import '../domain/quiz.dart';

class QuizRemoteDataSource {
  QuizRemoteDataSource(this._dio);

  final Dio _dio;
  final String _url = 'https://api.jsonbin.io/v3/b/68f20fc6d0ea881f40a7abaf';

  Future<List<Quiz>> fetchQuizzes() async {
    final response = await _dio.get(_url);
    final List<dynamic> list = response.data['record'] as List;
    return list.map((json) => Quiz.fromJson(json)).toList();
  }
}
