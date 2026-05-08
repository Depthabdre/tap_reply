import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../app/env_config.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/constants/reply_tones.dart';
import '../../domain/entities/conversation_context.dart';
import '../models/reply_option_model.dart';

abstract class GeminiApiService {
  Future<List<ReplyOptionModel>> generateReplies(ConversationContext context, ReplyTone tone);
}

class GeminiApiServiceImpl implements GeminiApiService {
  final http.Client client;

  GeminiApiServiceImpl({required this.client});

  @override
  Future<List<ReplyOptionModel>> generateReplies(ConversationContext context, ReplyTone tone) async {
    final apiKey = EnvConfig.geminiApiKey;
    final url = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$apiKey');

    final prompt = 'Context: ${context.text}. Generate 3 distinct reply options in a ${tone.nameString} tone. '
        'Format as a JSON array of strings.';

    final response = await client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'contents': [
          {
            'parts': [
              {'text': prompt}
            ]
          }
        ]
      }),
    );

    if (response.statusCode == 200) {
      try {
        final decoded = json.decode(response.body);
        final candidates = decoded['candidates'] as List<dynamic>;
        
        if (candidates.isEmpty) {
          throw ServerException(message: 'No candidates returned from Gemini.');
        }

        final contentText = candidates[0]['content']['parts'][0]['text'] as String;
        
        // Find JSON array within the markdown block if it exists
        final jsonMatch = RegExp(r'\[.*\]', dotAll: true).firstMatch(contentText);
        String jsonString = contentText;
        if (jsonMatch != null) {
          jsonString = jsonMatch.group(0)!;
        }

        final List<dynamic> optionsList = json.decode(jsonString);
        return optionsList.map((e) => ReplyOptionModel(text: e.toString())).toList();
      } catch (e) {
        throw ServerException(message: 'Failed to parse Gemini response: $e');
      }
    } else if (response.statusCode == 429) {
      throw RateLimitException(message: 'Rate limit exceeded. Please try again later.');
    } else {
      throw ServerException(message: 'Server returned error: ${response.statusCode}');
    }
  }
}
