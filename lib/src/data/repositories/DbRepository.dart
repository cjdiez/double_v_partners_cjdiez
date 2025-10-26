// ignore: file_names
abstract class DbRepository {
  Future<Map<String, dynamic>> getObject(String key);
  Future<bool> saveObject(String key, Map<String, dynamic> object);
  Future<bool> saveList(String key, List<Object> list);
  Future<List<dynamic>> getList(String key);
  Future<void> removeObject(String key);
  Future<void> removeAllObjects(List<String> keys);
}