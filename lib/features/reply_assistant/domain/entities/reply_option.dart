import 'package:equatable/equatable.dart';

class ReplyOption extends Equatable {
  final String text;

  const ReplyOption({required this.text});

  @override
  List<Object?> get props => [text];
}
