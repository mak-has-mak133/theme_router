import 'package:api_http/data/datasource/local_datasource/local_datasource.dart';
import 'package:api_http/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  final LocalDatasource localDatasource;
  AuthRepositoryImpl(this.localDatasource);

  @override
  Future<void> registerUser({
    required String name,
    required String password,
    required String email,
  }) {
    return localDatasource.registerUser(
      name: name,
      password: password,
      email: email,
    );
  }
}
