import 'package:apiproject1/models/user_dob.dart';
import 'package:apiproject1/models/user_location.dart';
import 'package:apiproject1/models/user_name.dart';
import 'package:flutter/foundation.dart';

class Users {
  final String gender;
  final String email;
  final String phone;
  final String cell;
  final String nat;
  final UserNames names;
  final UserDob dob;
  final UserLocation location;
  Users({
    required this.gender,
    required this.email,
    required this.phone,
    required this.cell,
    required this.nat,
    required this.names,
    required this.dob,
    required this.location,
  });

  factory Users.fromMap(Map<String, dynamic> e) {
    final name = UserNames.fromMap(e['name']);

    
    final dob = UserDob.fromMap(e['dob']);
    final location = UserLocation.fromMap(e['location']);

    return Users(
      cell: e['cell'],
      email: e['email'],
      gender: e['gender'],
      phone: e["phone"],
      nat: e['nat'],
      names: name,
      dob: dob,
      location: location,
    );
  }

  String get fullname {
    return '${names.title} ${names.first} ${names.last}';
  }
}
