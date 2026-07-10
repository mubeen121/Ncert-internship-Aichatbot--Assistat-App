import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

/// Handles all communication with the AI backend (Groq API).
///
/// Keeping this logic in its own class (separate from the UI)
/// makes the code easier to read, test, and swap out later
/// (e.g. switching from Groq to Gemini only requires editing this file).
class ChatService {
  /// Sends the user's [prompt] to the AI and returns the reply text.
  ///
  /// Throws an [Exception] with a friendly message if something
  /// goes wrong (no internet, bad API key, server error, etc.)
  Future<String> sendToAI(String prompt, List<Map<String, String>> history) async {
    if (ApiConfig.groqApiKey == "YOUR_GROQ_API_KEY_HERE" ||
        ApiConfig.groqApiKey.isEmpty) {
      throw Exception(
        "No API key found. Please add your free Groq API key in "
        "lib/services/api_config.dart (see the instructions in that file).",
      );
    }

    try {
      final response = await http
          .post(
            Uri.parse(ApiConfig.groqEndpoint),
            headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer ${ApiConfig.groqApiKey}",
            },
            body: jsonEncode({
              "model": ApiConfig.model,
              "messages": [
                {
                  "role": "system",
                  "content":
                      "You are a helpful, concise AI assistant inside a mobile chat app. "
                      "Keep answers clear and friendly."
                },
                ...history,
                {"role": "user", "content": prompt},
              ],
              "temperature": 0.7,
              "max_tokens": 512,
            }),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final reply = data["choices"]?[0]?["message"]?["content"];
        if (reply == null || reply.toString().trim().isEmpty) {
          throw Exception("The AI returned an empty response. Please try again.");
        }
        return reply.toString().trim();
      } else if (response.statusCode == 401) {
        throw Exception("Invalid API key. Please check api_config.dart.");
      } else if (response.statusCode == 429) {
        throw Exception("Rate limit reached. Please wait a moment and try again.");
      } else {
        throw Exception(
            "Server error (${response.statusCode}). Please try again shortly.");
      }
    } on http.ClientException {
      throw Exception("Network error. Please check your internet connection.");
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception("Something went wrong: no internet or the AI is unreachable.");
    }
  }
}
