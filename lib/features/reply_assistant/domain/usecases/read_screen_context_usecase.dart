import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/reply_repository.dart';

class ReadScreenContextUseCase implements UseCase<String, NoParams> {
  final ReplyRepository repository;

  ReadScreenContextUseCase(this.repository);

  @override
  Future<Either<Failures, String>> call(NoParams params) async {
    return await repository.getScreenContext();
  }
}
