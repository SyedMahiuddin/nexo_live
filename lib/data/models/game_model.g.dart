// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameModel _$GameModelFromJson(Map<String, dynamic> json) => GameModel(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  thumbnailUrl: json['thumbnailUrl'] as String,
  bannerUrl: json['bannerUrl'] as String?,
  category: $enumDecode(_$GameCategoryEnumMap, json['category']),
  playerCount: json['playerCount'] as int? ?? 0,
  minPlayers: json['minPlayers'] as int? ?? 1,
  maxPlayers: json['maxPlayers'] as int? ?? 100,
  isOnline: json['isOnline'] as bool? ?? true,
  rating: json['rating'] as int? ?? 0,
  tags:
  (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  gameUrl: json['gameUrl'] as String?,
);

Map<String, dynamic> _$GameModelToJson(GameModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'thumbnailUrl': instance.thumbnailUrl,
  'bannerUrl': instance.bannerUrl,
  'category': _$GameCategoryEnumMap[instance.category]!,
  'playerCount': instance.playerCount,
  'minPlayers': instance.minPlayers,
  'maxPlayers': instance.maxPlayers,
  'isOnline': instance.isOnline,
  'rating': instance.rating,
  'tags': instance.tags,
  'gameUrl': instance.gameUrl,
};

const _$GameCategoryEnumMap = {
  GameCategory.casual: 'casual',
  GameCategory.action: 'action',
  GameCategory.strategy: 'strategy',
  GameCategory.puzzle: 'puzzle',
  GameCategory.multiplayer: 'multiplayer',
};