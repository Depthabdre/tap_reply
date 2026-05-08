import 'package:equatable/equatable.dart';

abstract class Failures extends Equatable {
  final String message;
  
  const Failures({this.message = "Something went wrong. Please try again."});
  
  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failures {
  const ServerFailure({super.message});
}

class CacheFailure extends Failures {
  const CacheFailure({super.message});
}

class NetworkFailure extends Failures {
  const NetworkFailure({super.message = "Please check your internet connection"});
}

class RateLimitFailure extends Failures {
  const RateLimitFailure({super.message = "Too many requests."});
}

class UnknownFailure extends Failures {
  const UnknownFailure({super.message = 'Something went wrong.'});
}
