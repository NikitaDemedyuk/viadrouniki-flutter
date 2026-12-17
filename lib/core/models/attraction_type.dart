import 'package:viadrouniki/core/network/envelopes.dart';

class AttractionType {
  const new({required this.name});

  factory fromJson(JsonMap json) =>
      AttractionType(name: json['name'] as String);

  final String name;
}
