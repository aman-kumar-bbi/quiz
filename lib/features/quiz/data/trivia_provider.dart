import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:quiz_app/features/quiz/data/trivia_api.dart';
import 'package:quiz_app/features/quiz/data/trivia_repository.dart';

final httpClientProvider = Provider<http.Client>((ref) {
  return http.Client();
});

final triviaApiProvider = Provider<TriviaApi>((ref) {
  return TriviaApi(ref.read(httpClientProvider));
});

final triviaRepositoryProvider = Provider<TriviaRepository>((ref) {
  return TriviaRepository(ref.read(triviaApiProvider));
});
