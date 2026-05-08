import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/constants/reply_tones.dart';
import '../entities/conversation_context.dart';
import '../entities/reply_option.dart';
import '../repositories/reply_repository.dart';

class GenerateRepliesUseCase implements UseCase<List<ReplyOption>, GenerateRepliesParams> {
  final ReplyRepository repository;

  GenerateRepliesUseCase(this.repository);

  @override
  Future<Either<Failures, List<ReplyOption>>> call(GenerateRepliesParams params) async {
    return await repository.generateReplies(params.context, params.tone);
  }
}

class GenerateRepliesParams extends Equatable {
  final ConversationContext context;
  final ReplyTone tone;

  const GenerateRepliesParams({required this.context, required this.tone});

  @override
  List<Object?> get props => [context, tone];
}
