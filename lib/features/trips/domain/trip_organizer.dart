import 'package:viadrouniki/core/network/envelopes.dart';

class TripOrganizer {
  const new({
    required this.id,
    required this.name,
    required this.firstName,
    required this.lastName,
    this.instagram,
  });

  factory fromJson(JsonMap json) => TripOrganizer(
    id: json['id'] as int,
    name: json['name'] as String,
    firstName: json['first_name'] as String,
    lastName: json['last_name'] as String,
    instagram: json['instagram'] as String?,
  );

  final int id;
  final String name;
  final String firstName;
  final String lastName;
  final String? instagram;
}
