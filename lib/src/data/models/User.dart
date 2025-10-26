// ignore: file_names
import 'dart:convert';

import 'package:double_v_partners_cjdiez/src/data/models/Address.dart';

List<User> usersFromJson(List list) => list.map((tagJson) => User.fromJson(tagJson)).toList();
String usersToJson(List<User> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class User {
  String? name;
  String? lastName;
  String? birthDate;
  List? addresses;

  User({
    required this.name,
    required this.lastName,
    required this.birthDate,
    required this.addresses,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    name: json[_name],
    lastName: json[_lastName],
    birthDate: json[_birthDate],
    addresses: _parseAddresses(json[_addresses])
  );


  static List? _parseAddresses(dynamic value) => (
    value == null ? null : 
      (value is String ? addressesFromJson(jsonDecode(value) as List) : 
        (value is List<dynamic> ? addressesFromJson(value) : null)
      )
  );

  Map<String, dynamic> toJson() => {
    _name: name,
    _lastName: lastName,
    _birthDate: birthDate,
    _addresses: addresses != null ? addressesToJson(addresses as List<Address>) : null
  };

  static String getModelName() => "user";
}

const _name = "name";
const _lastName = "last_name";
const _birthDate = "birth_date";
const _addresses = "addresses";