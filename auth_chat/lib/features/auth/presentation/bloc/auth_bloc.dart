// lib/features/auth/presentation/bloc/auth_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/signup.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final Signup _signup;
  final Login _login;
  final Logout _logout;

  AuthBloc({
    required Signup signup,
    required Login login,
    required Logout logout,
  })  : _signup = signup,
        _login = login,
        _logout = logout,
        super(AuthInitial()) {
    on<SignupEvent>(_onSignupEvent);
    on<LoginEvent>(_onLoginEvent);
    on<LogoutEvent>(_onLogoutEvent);
  }

  Future<void> _onLoginEvent(
    LoginEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _login(
      email: event.email,
      password: event.password,
    );
    result.fold(
      (failure) => emit(AuthFailure(mapFailureToMessage(failure))),
      (user) => emit(Authenticated(user)),
    );
  }

  Future<void> _onSignupEvent(
    SignupEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _signup(
      name: event.name,
      email: event.email,
      password: event.password,
    );
    result.fold(
      (failure) => emit(AuthFailure(mapFailureToMessage(failure))),
      (_) => emit(SignupSuccess()),
    );
  }

  Future<void> _onLogoutEvent(
    LogoutEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _logout();
    result.fold(
      (failure) => emit(AuthFailure(mapFailureToMessage(failure))),
      (_) => emit(Unauthenticated()),
    );
  }
}
  String mapFailureToMessage(failure) {
    late String message;
    switch (failure) {
      case OfflineFailure():
        message = 'Please connect to the internet!';
        break;
      case ServerFailure():
        message = 'Server Failure!';
        break;
      case CacheFailure():
        message = 'Cache Failure!';
        break;
      default:
        message = 'Unexpected Error!';
        break;
    }
    return message;
  }

