part of 'reply_bloc.dart';

abstract class ReplyState extends Equatable {
  const ReplyState();

  @override
  List<Object?> get props => [];
}

class ReplyInitial extends ReplyState {}

class ReplyLoading extends ReplyState {}

class ScreenContextLoaded extends ReplyState {
  final ConversationContext context;
  final ReplyTone selectedTone;

  const ScreenContextLoaded({
    required this.context,
    this.selectedTone = ReplyTone.normal,
  });

  ScreenContextLoaded copyWith({
    ConversationContext? context,
    ReplyTone? selectedTone,
  }) {
    return ScreenContextLoaded(
      context: context ?? this.context,
      selectedTone: selectedTone ?? this.selectedTone,
    );
  }

  @override
  List<Object?> get props => [context, selectedTone];
}

class RepliesGeneratedSuccess extends ReplyState {
  final List<ReplyOption> options;

  const RepliesGeneratedSuccess(this.options);

  @override
  List<Object?> get props => [options];
}

class ReplyError extends ReplyState {
  final String message;

  const ReplyError(this.message);

  @override
  List<Object?> get props => [message];
}
