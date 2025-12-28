// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stream_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StreamModel _$StreamModelFromJson(Map<String, dynamic> json) => StreamModel(
  id: json['id'] as String,
  creator: UserModel.fromJson(json['creator'] as Map<String, dynamic>),
  title: json['title'] as String,
  description: json['description'] as String?,
  thumbnail: json['thumbnail'] as String?,
  type: $enumDecode(_$StreamTypeEnumMap, json['type']),
  status: $enumDecodeNullable(_$StreamStatusEnumMap, json['status']) ??
      StreamStatus.live,
  isLive: json['isLive'] as bool? ?? true,
  viewerCount: json['viewerCount'] as int? ?? 0,
  likeCount: json['likeCount'] as int? ?? 0,
  commentCount: json['commentCount'] as int? ?? 0,
  giftCount: json['giftCount'] as int? ?? 0,
  shareCount: json['shareCount'] as int? ?? 0,
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  startedAt: DateTime.parse(json['startedAt'] as String),
  endedAt: json['endedAt'] == null
      ? null
      : DateTime.parse(json['endedAt'] as String),
  streamUrl: json['streamUrl'] as String?,
  isPrivate: json['isPrivate'] as bool? ?? false,
  maxViewers: json['maxViewers'] as int? ?? 1000,
  category: json['category'] as String?,
);

Map<String, dynamic> _$StreamModelToJson(StreamModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'creator': instance.creator.toJson(),
      'title': instance.title,
      'description': instance.description,
      'thumbnail': instance.thumbnail,
      'type': _$StreamTypeEnumMap[instance.type]!,
      'status': _$StreamStatusEnumMap[instance.status]!,
      'isLive': instance.isLive,
      'viewerCount': instance.viewerCount,
      'likeCount': instance.likeCount,
      'commentCount': instance.commentCount,
      'giftCount': instance.giftCount,
      'shareCount': instance.shareCount,
      'tags': instance.tags,
      'startedAt': instance.startedAt.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
      'streamUrl': instance.streamUrl,
      'isPrivate': instance.isPrivate,
      'maxViewers': instance.maxViewers,
      'category': instance.category,
    };

const _$StreamTypeEnumMap = {
  StreamType.video: 'video',
  StreamType.audio: 'audio',
};

const _$StreamStatusEnumMap = {
  StreamStatus.live: 'live',
  StreamStatus.ended: 'ended',
  StreamStatus.scheduled: 'scheduled',
};