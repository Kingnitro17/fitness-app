abstract class AuthRepository {
  Stream<String?> get authStateChanges;
  Future<void> signInWithEmail(String email, String password);
  Future<void> signUpWithEmail(String email, String password);
  Future<void> signOut();
  String? get currentUserUid;
}
