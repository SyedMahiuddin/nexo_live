// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventModel _$EventModelFromJson(Map<String, dynamic> json) => EventModel(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  bannerUrl: json['bannerUrl'] as String?,
  thumbnailUrl: json['thumbnailUrl'] as String?,
  type: $enumDecode(_$EventTypeEnumMap, json['type']),
  status: $enumDecode(_$EventStatusEnumMap, json['status']),
  startTime: DateTime.parse(json['startTime'] as String),
  endTime: DateTime.parse(json['endTime'] as String),
  host: json['host'] == null
      ? null
      : UserModel.fromJson(json['host'] as Map<String, dynamic>),
  participants: (json['participants'] as List<dynamic>?)
      ?.map((e) => UserModel.fromJson(e as Map<String, dynamic>))
      .toList() ??
      const [],
  maxParticipants: json['maxParticipants'] as int? ?? 100,
  prizePool: json['prizePool'] as int? ?? 0,
  prizes: json['prizes'] as Map<String, dynamic>?,
  rules: (json['rules'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList() ??
      const [],
  settings: json['settings'] as Map<String, dynamic>?,
  isPublic: json['isPublic'] as bool? ?? true,
  participantCount: json['participantCount'] as int? ?? 0,
  tags:
  (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$EventModelToJson(EventModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'bannerUrl': instance.bannerUrl,
      'thumbnailUrl': instance.thumbnailUrl,
      'type': _$EventTypeEnumMap[instance.type]!,
      'status': _$EventStatusEnumMap[instance.status]!,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'host': instance.host?.toJson(),
      'participants': instance.participants.map((e) => e.toJson()).toList(),
      'maxParticipants': instance.maxParticipants,
      'prizePool': instance.prizePool,
      'prizes': instance.prizes,
      'rules': instance.rules,
      'settings': instance.settings,
      'isPublic': instance.isPublic,
      'participantCount': instance.participantCount,
      'tags': instance.tags,
    };

const _$EventTypeEnumMap = {
  EventType.competition: 'competition',
  EventType.party: 'party',
  EventType.tournament: 'tournament',
  EventType.special: 'special',
};

const _$EventStatusEnumMap = {
  EventStatus.upcoming: 'upcoming',
  EventStatus.live: 'live',
  EventStatus.ended: 'ended',
};