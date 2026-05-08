part of 'reply_bloc.dart';

abstract class ReplyEvent extends Equatable {
  const ReplyEvent();

  @override
  List<Object?> get props => [];
}

class ReplyOverlayOpened extends ReplyEvent {}

class ReadScreenRequested extends ReplyEvent {}

class ToneSelected extends ReplyEvent {
  final ReplyTone tone;
  
  const ToneSelected(this.tone);

  @override
  List<Object?> get props => [tone];
}

class GenerateRepliesRequested extends ReplyEvent {
  final ConversationContext context;
  final ReplyTone tone;

  const GenerateRepliesRequested(this.context, this.tone);

  @override
  List<Object?> get props => [context, tone];
}

class ReplyCopied extends ReplyEvent {
  final ReplyOption reply;

  const ReplyCopied(this.reply);

  @override
  List<Object?> get props => [reply];
}
