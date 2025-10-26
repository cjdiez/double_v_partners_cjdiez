// ignore: file_names
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:double_v_partners_cjdiez/src/data/repositories/DbRepository.dart';

class DbPersistence implements DbRepository {

  static Map<String, dynamic> emptyValue = <String, dynamic>{};
  static List<Map<String, dynamic>> emptyListValue = List.empty();
  
  String _generateKey(String key) => key;
  
  @override
  Future<bool> saveObject(String key, Map<String, dynamic> object) async {
    final prefs = await SharedPreferences.getInstance();
    object.removeWhere((_, value) => value == null);
    final string = const JsonEncoder().convert(object);
    return await prefs.setString(_generateKey(key), string);
  }

  @override
  Future<bool> saveList(String key, List<Object> list) async {
    final prefs = await SharedPreferences.getInstance();    
    final string = const JsonEncoder().convert(list);
    return await prefs.setString(_generateKey(key), string);
  }

  @override
  Future<List<dynamic>> getList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final objectString = prefs.getString(_generateKey(key));
    if (objectString != null) {
      return const JsonDecoder().convert(objectString) as List<dynamic>;
    }
    return emptyListValue;
  }

  @override
  Future<Map<String, dynamic>> getObject(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final objectString = prefs.getString(_generateKey(key));
    if (objectString != null) {
      return const JsonDecoder().convert(objectString) as Map<String, dynamic>;
    }
    return emptyValue;
  }

  @override
  Future<void> removeObject(String key) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(_generateKey(key));
  }

  @override
  Future<void> removeAllObjects(List<String> keys) async {
    final prefs = await SharedPreferences.getInstance();
    for (var key in keys) {
      prefs.remove(_generateKey(key));  
    } 
  }
}