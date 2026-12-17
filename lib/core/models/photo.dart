import 'package:viadrouniki/core/network/envelopes.dart';

class Photo {
  const new({
    required this.id,
    required this.mediaId,
    required this.url,
    required this.urlMobile,
    required this.isMain,
    required this.sortOrder,
    this.alt,
  });

  factory fromJson(JsonMap json) => Photo(
    id: json['id'] as int,
    mediaId: json['media_id'] as int,
    url: Uri.parse(json['url'] as String),
    urlMobile: Uri.parse(json['url_mobile'] as String),
    alt: json['alt'] as String?,
    isMain: json['is_main'] as bool,
    sortOrder: json['sort_order'] as int,
  );

  final int id;
  final int mediaId;
  final Uri url;
  final Uri urlMobile;
  final String? alt;
  final bool isMain;
  final int sortOrder;
}
