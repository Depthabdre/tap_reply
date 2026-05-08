import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/constants/reply_tones.dart';
import '../../domain/entities/conversation_context.dart';
import '../../domain/entities/reply_option.dart';
import '../../domain/usecases/read_screen_context_usecase.dart';
import '../../domain/usecases/generate_replies_usecase.dart';

part 'reply_event.dart';
part 'reply_state.dart';

class ReplyBloc extends Bloc<ReplyEvent, ReplyState> {
  final ReadScreenContextUseCase readScreenContext;
  final GenerateRepliesUseCase generateReplies;

  ReplyBloc({
    required this.readScreenContext,
    required this.generateReplies,
  }) : super(ReplyInitial()) {
    on<ReplyOverlayOpened>(_onReplyOverlayOpened);
    on<ReadScreenRequested>(_onReadScreenRequested);
    on<ToneSelected>(_onToneSelected);
    on<GenerateRepliesRequested>(_onGenerateRepliesRequested);
    on<ReplyCopied>(_onReplyCopied);
  }

  Future<void> _handleFailure(Failures failure, Emitter<ReplyState> emit) async {
    emit(ReplyError(failure.message));
  }

  void _onReplyOverlayOpened(ReplyOverlayOpened event, Emitter<ReplyState> emit) {
    emit(ReplyInitial());
  }

  Future<void> _onReadScreenRequested(ReadScreenRequested event, Emitter<ReplyState> emit) async {
    emit(ReplyLoading());
    final result = await readScreenContext(NoParams());
    
    await result.fold(
      (failure) async => await _handleFailure(failure, emit),
      (text) async => emit(ScreenContextLoaded(context: ConversationContext(text: text))),
    );
  }

  void _onToneSelected(ToneSelected event, Emitter<ReplyState> emit) {
    final currentState = state;
    if (currentState is ScreenContextLoaded) {
      emit(currentState.copyWith(selectedTone: event.tone));
    }
  }

  Future<void> _onGenerateRepliesRequested(GenerateRepliesRequested event, Emitter<ReplyState> emit) async {
    emit(ReplyLoading());
    final result = await generateReplies(
      GenerateRepliesParams(context: event.context, tone: event.tone),
    );
    
    await result.fold(
      (failure) async => await _handleFailure(failure, emit),
      (options) async => emit(RepliesGeneratedSuccess(options)),
    );
  }

  void _onReplyCopied(ReplyCopied event, Emitter<ReplyState> emit) {
    // In a real app, this might just trigger a side effect (like copying to clipboard)
    // and potentially returning to the initial state or retaining the success state.
    // For now, we maintain the current state.
  }
}
