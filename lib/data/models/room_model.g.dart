// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RoomModel _$RoomModelFromJson(Map<String, dynamic> json) => RoomModel(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  welcomeMessage: json['welcomeMessage'] as String?,
  host: UserModel.fromJson(json['host'] as Map<String, dynamic>),
  type: $enumDecode(_$RoomTypeEnumMap, json['type']),
  category: $enumDecode(_$RoomCategoryEnumMap, json['category']),
  thumbnail: json['thumbnail'] as String?,
  participants: (json['participants'] as List<dynamic>?)
      ?.map((e) => UserModel.fromJson(e as Map<String, dynamic>))
      .toList() ??
      const [],
  speakers: (json['speakers'] as List<dynamic>?)
      ?.map((e) => UserModel.fromJson(e as Map<String, dynamic>))
      .toList() ??
      const [],
  moderatorIds: (json['moderatorIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList() ??
      const [],
  maxParticipants: json['maxParticipants'] as int? ?? 100,
  isPublic: json['isPublic'] as bool? ?? true,
  isLocked: json['isLocked'] as bool? ?? false,
  password: json['password'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  settings: json['settings'] as Map<String, dynamic>?,
  blockedUserIds: (json['blockedUserIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList() ??
      const [],
  likeCount: json['likeCount'] as int? ?? 0,
  tags:
  (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$RoomModelToJson(RoomModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'welcomeMessage': instance.welcomeMessage,
  'host': instance.host.toJson(),
  'type': _$RoomTypeEnumMap[instance.type]!,
  'category': _$RoomCategoryEnumMap[instance.category]!,
  'thumbnail': instance.thumbnail,
  'participants': instance.participants.map((e) => e.toJson()).toList(),
  'speakers': instance.speakers.map((e) => e.toJson()).toList(),
  'moderatorIds': instance.moderatorIds,
  'maxParticipants': instance.maxParticipants,
  'isPublic': instance.isPublic,
  'isLocked': instance.isLocked,
  'password': instance.password,
  'createdAt': instance.createdAt.toIso8601String(),
  'settings': instance.settings,
  'blockedUserIds': instance.blockedUserIds,
  'likeCount': instance.likeCount,
  'tags': instance.tags,
};

const _$RoomTypeEnumMap = {
  RoomType.video: 'video',
  RoomType.audio: 'audio',
};

const _$RoomCategoryEnumMap = {
  RoomCategory.party: 'party',
  RoomCategory.music: 'music',
  RoomCategory.gaming: 'gaming',
  RoomCategory.talk: 'talk',
  RoomCategory.casual: 'casual',
  RoomCategory.loud: 'loud',
  RoomCategory.love: 'love',
};