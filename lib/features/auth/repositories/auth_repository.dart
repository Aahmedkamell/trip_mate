import 'package:trip_mate/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:trip_mate/features/auth/data/models/user_model.dart';

class AuthRepository {
  new(this._authRemoteDataSource);

  final AuthRemoteDataSource _authRemoteDataSource;

  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final user = await _authRemoteDataSource.register(
      name: name,
      email: email,
      password: password,
    );
    return UserModel(id: user.uid, name: name, email: email);
  }

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final user = await _authRemoteDataSource.login(email: email, password: password);
    return UserModel.fromFirebaseUser(user);
  }
}
