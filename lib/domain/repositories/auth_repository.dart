abstract class AuthRepository {
  Future<void> registerUser({
    required String name,
    required String password,
    required String email,
  });
}
