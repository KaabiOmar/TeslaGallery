// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhotoModel _$PhotoModelFromJson(Map<String, dynamic> json) => PhotoModel(
      id: json['id'] as String,
      urls: Urls.fromJson(json['urls'] as Map<String, dynamic>),
      altDescription: json['alt_description'] as String?,
    );

Map<String, dynamic> _$PhotoModelToJson(PhotoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'urls': instance.urls,
      'alt_description': instance.altDescription,
    };

Urls _$UrlsFromJson(Map<String, dynamic> json) => Urls(
      small: json['small'] as String,
      regular: json['regular'] as String,
    );

Map<String, dynamic> _$UrlsToJson(Urls instance) => <String, dynamic>{
      'small': instance.small,
      'regular': instance.regular,
    };
