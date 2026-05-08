import 'package:equatable/equatable.dart';

class ConversationContext extends Equatable {
  final String text;

  const ConversationContext({required this.text});

  @override
  List<Object?> get props => [text];
}
