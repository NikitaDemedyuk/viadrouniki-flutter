import 'package:viadrouniki/core/models/attraction_type.dart';
import 'package:viadrouniki/core/network/envelopes.dart';

class TripAttraction {
  const new({
    required this.id,
    required this.pointId,
    required this.name,
    required this.slug,
    required this.latitude,
    required this.longitude,
    required this.sortOrder,
    this.type,
  });

  factory fromJson(JsonMap json) => TripAttraction(
    id: json['trip_attraction_id'] as int,
    pointId: json['id'] as int,
    name: json['name'] as String,
    slug: json['slug'] as String,
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
    sortOrder: json['sort_order'] as int,
    type: switch (json['type']) {
      final JsonMap type => AttractionType.fromJson(type),
      _ => null,
    },
  );

  final int id;
  final int pointId;
  final String name;
  final String slug;
  final double latitude;
  final double longitude;
  final int sortOrder;
  final AttractionType? type;
}
