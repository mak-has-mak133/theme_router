abstract class LocalDatasource {
  Future<void> registerUser({
    required String name,
    required String password,
    required String email,
  });
}
