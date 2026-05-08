import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/constants/reply_tones.dart';
import '../entities/conversation_context.dart';
import '../entities/reply_option.dart';

abstract class ReplyRepository {
  Future<Either<Failures, String>> getScreenContext();
  Future<Either<Failures, List<ReplyOption>>> generateReplies(ConversationContext context, ReplyTone tone);
}
