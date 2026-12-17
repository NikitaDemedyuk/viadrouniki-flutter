import 'package:viadrouniki/core/network/envelopes.dart';

class MainPhoto {
  const new({
    required this.id,
    required this.url,
    required this.urlMobile,
    this.alt,
  });

  factory fromJson(JsonMap json) => MainPhoto(
    id: json['id'] as int,
    url: Uri.parse(json['url'] as String),
    urlMobile: Uri.parse(json['url_mobile'] as String),
    alt: json['alt'] as String?,
  );

  final int id;
  final Uri url;
  final Uri urlMobile;
  final String? alt;
}
