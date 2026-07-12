abstract interface class AuthService {
  Future<void> signInAnonymouslyForMock();
  Future<void> signOut();
}

class MockAuthService implements AuthService {
  @override
  Future<void> signInAnonymouslyForMock() async {}

  @override
  Future<void> signOut() async {}
}
