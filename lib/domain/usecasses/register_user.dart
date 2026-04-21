import 'package:api_http/domain/repositories/auth_repository.dart';

class RegisterUser {
  final AuthRepository authRepository;
  RegisterUser(this.authRepository);
  Future<void> call({
    required String name,
    required String password,
    required String email,
  }) {
    return authRepository.registerUser(
      name: name,
      password: password,
      email: email,
    );
  }
}
