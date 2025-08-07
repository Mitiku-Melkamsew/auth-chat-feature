abstract class LocalDataSource {
  Future<void> cacheToken();
  Future<void> clearToken();
}
