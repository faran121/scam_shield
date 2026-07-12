abstract interface class RemoteConfigService {
  bool get b2bHooksEnabled;
}

class MockRemoteConfigService implements RemoteConfigService {
  @override
  bool get b2bHooksEnabled => false;
}
