import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../app/env_config.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/constants/reply_tones.dart';
import '../../domain/entities/conversation_context.dart';
import '../models/reply_option_model.dart';

abstract class OpenAIApiService {
  Future<List<ReplyOptionModel>> generateReplies(ConversationContext context, ReplyTone tone);
}

class OpenAIApiServiceImpl implements OpenAIApiService {
  final http.Client client;

  OpenAIApiServiceImpl({required this.client});

  @override
  Future<List<ReplyOptionModel>> generateReplies(ConversationContext context, ReplyTone tone) async {
    final apiKey = EnvConfig.openAIApiKey;
    final url = Uri.parse('https://api.openai.com/v1/chat/completions');

    final prompt = 'Generate 3 distinct reply options for the following message conversation. '
        'The tone should be ${tone.nameString}.\n\n'
        'ConversationContext:\n${context.text}\n\n'
        'Return ONLY a JSON array of objects with a "text" field containing each reply.';

    final response = await client.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
      body: json.encode({
        'model': 'gpt-3.5-turbo',
        'messages': [
          {'role': 'system', 'content': 'You are a helpful chat assistant.'},
          {'role': 'user', 'content': prompt}
        ],
        'temperature': 0.7,
      }),
    );

    if (response.statusCode == 200) {
      try {
        final decoded = json.decode(response.body);
        final content = decoded['choices'][0]['message']['content'] as String;
        // Parse the JSON array returned by the API
        final List<dynamic> optionsJson = json.decode(content);
        return optionsJson.map((e) => ReplyOptionModel.fromJson(e)).toList();
      } catch (e) {
        throw ServerException(message: 'Failed to parse AI response: $e');
      }
    } else if (response.statusCode == 429) {
      throw RateLimitException(message: 'Rate limit exceeded. Please try again later.');
    } else {
      throw ServerException(message: 'Server returned error: ${response.statusCode}');
    }
  }
}
