import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/constants/reply_tones.dart';
import '../../domain/entities/conversation_context.dart';
import '../../domain/entities/reply_option.dart';
import '../../domain/repositories/reply_repository.dart';
import '../services/accessibility_service.dart';
import '../services/gemini_api_service.dart';

class ReplyRepositoryImpl implements ReplyRepository {
  final NetworkInfo networkInfo;
  final GeminiApiService geminiApiService;
  final AccessibilityService accessibilityService;

  ReplyRepositoryImpl({
    required this.networkInfo,
    required this.geminiApiService,
    required this.accessibilityService,
  });

  @override
  Future<Either<Failures, String>> getScreenContext() async {
    try {
      final text = await accessibilityService.getScreenText();
      return Right(text);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } on UnknownException catch (e) {
      return Left(UnknownFailure(message: e.message));
    } catch (e) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failures, List<ReplyOption>>> generateReplies(
    ConversationContext context,
    ReplyTone tone,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final replyOptions = await geminiApiService.generateReplies(context, tone);
        return Right(replyOptions);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on RateLimitException catch (e) {
        return Left(RateLimitFailure(message: e.message));
      } catch (e) {
        return const Left(UnknownFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }
}
