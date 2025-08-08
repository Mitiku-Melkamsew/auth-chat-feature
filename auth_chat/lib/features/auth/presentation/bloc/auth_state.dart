// lib/features/auth/presentation/bloc/auth_state.dart
part of 'auth_bloc.dart';

@immutable
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

// State for when the user is successfully signed in
class Authenticated extends AuthState {
  final User user;

  const Authenticated(this.user);

  @override
  List<Object> get props => [user];
}

// State for when the user is not signed in
class Unauthenticated extends AuthState {}

// A temporary state to signal that signup was successful
class SignupSuccess extends AuthState {}

// State for when an error occurs
class AuthFailure extends AuthState {
  final String message;

  const AuthFailure(this.message);

  @override
  List<Object> get props => [message];
}