import 'package:equatable/equatable.dart';

abstract class Exception extends Equatable {}

class ServerException implements Exception {
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class CacheException implements Exception {
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}
