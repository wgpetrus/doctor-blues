/// Integração com backend de autenticação.
class AuthRepository {
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    // TODO: integrar com endpoint POST /auth/login
  }

  Future<void> signInWithGoogle() async {
    // TODO: integrar com provedor Google OAuth
  }

  Future<void> signInWithMicrosoft() async {
    // TODO: integrar com provedor Microsoft OAuth
  }

  Future<void> signUp({
    required String first_name,
    required String last_name,
    required String email,
    required String password,
  }) async {
    // TODO: integrar com endpoint POST /auth/register
  }

  Future<void> resetPassword({required String email}) async {
    // TODO: integrar com endpoint POST /auth/forgot-password
  }

  Future<void> signOut() async {
    // TODO: integrar com endpoint POST /auth/logout
  }
}
