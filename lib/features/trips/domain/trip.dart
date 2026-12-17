import 'package:viadrouniki/core/models/main_photo.dart';
import 'package:viadrouniki/core/models/photo.dart';
import 'package:viadrouniki/core/network/envelopes.dart';
import 'package:viadrouniki/features/trips/domain/trip_attraction.dart';
import 'package:viadrouniki/features/trips/domain/trip_organizer.dart';
import 'package:viadrouniki/features/trips/domain/trip_status.dart';

class Trip {
  const new({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.number,
    required this.slug,
    required this.description,
    required this.startDate,
    required this.meetingPoint,
    required this.meetingTime,
    required this.status,
    required this.currentParticipants,
    required this.attractionsCount,
    required this.user,
    required this.mainPhoto,
    this.routeLengthKm,
    this.endDate,
    this.photos,
    this.attractions,
  });

  factory fromJson(JsonMap json) => Trip(
    id: json['id'] as int,
    title: json['title'] as String,
    subtitle: json['subtitle'] as String,
    number: json['number'] as int,
    slug: json['slug'] as String,
    description: json['description'] as String,
    routeLengthKm: json['route_length_km'] as int?,
    startDate: DateTime.parse(json['start_date'] as String),
    endDate: switch (json['end_date']) {
      final String date => DateTime.parse(date),
      _ => null,
    },
    meetingPoint: json['meeting_point'] as String,
    meetingTime: json['meeting_time'] as String,
    status: TripStatus.fromJson(json['status'] as String),
    currentParticipants: json['current_participants'] as int,
    attractionsCount: json['attractions_count'] as int,
    user: TripOrganizer.fromJson(json['user'] as JsonMap),
    mainPhoto: MainPhoto.fromJson(json['main_photo'] as JsonMap),
    photos: (json['photos'] as List<dynamic>?)
        ?.map((photo) => Photo.fromJson(photo as JsonMap))
        .toList(),
    attractions: (json['attractions'] as List<dynamic>?)
        ?.map((attraction) => TripAttraction.fromJson(attraction as JsonMap))
        .toList(),
  );

  final int id;
  final String title;
  final String subtitle;
  final int number;
  final String slug;
  final String description;
  final int? routeLengthKm;
  final DateTime startDate;
  final DateTime? endDate;
  final String meetingPoint;
  final String meetingTime;
  final TripStatus status;
  final int currentParticipants;
  final int attractionsCount;
  final TripOrganizer user;
  final MainPhoto mainPhoto;
  final List<Photo>? photos;
  final List<TripAttraction>? attractions;
}
