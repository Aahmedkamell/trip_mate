import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trip_mate/core/errors/failure.dart';
import 'package:trip_mate/features/auth/data/models/user_model.dart';
import 'package:trip_mate/features/auth/data/repositories/auth_repository.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(AuthInitial());

  final AuthRepository _repository;

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());

    try {
      final user = await _repository.register(
        name: name,
        email: email,
        password: password,
      );
      emit(AuthSuccess(user));
    } on Failure catch (e) {
      emit(AuthError(e.message));
    }
  }

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      final user = await _repository.login(email: email, password: password);
      emit(AuthSuccess(user));
    } on Failure catch (e) {
      emit(AuthError(e.message));
    }
  }
}
