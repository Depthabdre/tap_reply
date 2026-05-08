import '../../domain/entities/reply_option.dart';

class ReplyOptionModel extends ReplyOption {
  const ReplyOptionModel({required super.text});

  factory ReplyOptionModel.fromJson(Map<String, dynamic> json) {
    return ReplyOptionModel(
      text: json['text'] as String? ?? json['message']?['content'] as String? ?? '',
    );
  }
}
