import 'dart:convert';
import 'package:http/http.dart' as http;

class TriviaApi {
  TriviaApi(this._client);

  final http.Client _client;

  Future<List<dynamic>> fetchQuestions({
    required String difficulty,
    int amount = 10,
  }) async {
    final uri = Uri.parse(
      "https://the-trivia-api.com/api/questions?difficulty=$difficulty&limit=$amount",
    );

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception("Failed to load questions");
    }

    return jsonDecode(response.body) as List<dynamic>;
  }
}
