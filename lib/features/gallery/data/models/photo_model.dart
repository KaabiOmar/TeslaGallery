import 'package:json_annotation/json_annotation.dart';

part 'photo_model.g.dart';

@JsonSerializable()
class PhotoModel {
  final String id;
  final Urls urls;
  @JsonKey(name: 'alt_description')
  final String? altDescription;

  PhotoModel({
    required this.id,
    required this.urls,
    this.altDescription,
  });

  factory PhotoModel.fromJson(Map<String, dynamic> json) =>
      _$PhotoModelFromJson(json);

  Map<String, dynamic> toJson() => _$PhotoModelToJson(this);
}

@JsonSerializable()
class Urls {
  final String small;
  final String regular;

  Urls({
    required this.small,
    required this.regular,
  });

  factory Urls.fromJson(Map<String, dynamic> json) => _$UrlsFromJson(json);

  Map<String, dynamic> toJson() => _$UrlsToJson(this);
}
