// ignore: file_names
import 'dart:convert';

List<Address> addressesFromJson(List list) => list.map((tagJson) => Address.fromJson(tagJson)).toList();
String addressesToJson(List<Address> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Address {
  String? address;
  String? country;
  String? department;
  String? city;
  String? zipCode;
  String? latitude;
  String? longitude;

  Address({
    required this.country,
    required this.department,
    required this.city,
    required this.address,
    required this.zipCode,
    required this.latitude,
    required this.longitude
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    address: json[_address],
    country: json[_country],
    department: json[_department],
    city: json[_city],
    zipCode: json[_zipCode],
    latitude: json[_latitude],
    longitude: json[_longitude]
  );

  Map<String, dynamic> toJson() => {
    _address: address,
    _country: country,
    _department: department,
    _city: city,
    _zipCode: zipCode,
    _latitude: latitude,
    _longitude: longitude
  };

  static String getAddressParam() => _address;
  static String getCountryParam() => _country;
  static String getDepartmentParam() => _department;
  static String getCityParam() => _city;
  static String getZipCodeParam() => _zipCode;
  static String getLatitudeParam() => _latitude;
  static String getLongitudeParam() => _longitude;

  //static String getModelName() => ModelNames.Address.name.toString();   
}

const _country = "country";
const _department = "department";
const _city = "city";
const _address = "address";
const _zipCode = "zip_code";
const _latitude = "latitude";
const _longitude = "longitude";