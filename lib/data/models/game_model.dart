import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'game_model.g.dart';

enum GameCategory {
  @JsonValue('casual')
  casual,
  @JsonValue('action')
  action,
  @JsonValue('strategy')
  strategy,
  @JsonValue('puzzle')
  puzzle,
  @JsonValue('multiplayer')
  multiplayer,
}

@JsonSerializable()
class GameModel extends Equatable {
  final String id;
  final String name;
  final String description;
  final String thumbnailUrl;
  final String? bannerUrl;
  final GameCategory category;
  final int playerCount;
  final int minPlayers;
  final int maxPlayers;
  final bool isOnline;
  final int rating;
  final List<String> tags;
  final String? gameUrl;

  const GameModel({
    required this.id,
    required this.name,
    required this.description,
    required this.thumbnailUrl,
    this.bannerUrl,
    required this.category,
    this.playerCount = 0,
    this.minPlayers = 1,
    this.maxPlayers = 100,
    this.isOnline = true,
    this.rating = 0,
    this.tags = const [],
    this.gameUrl,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) =>
      _$GameModelFromJson(json);

  Map<String, dynamic> toJson() => _$GameModelToJson(this);

  GameModel copyWith({
    String? id,
    String? name,
    String? description,
    String? thumbnailUrl,
    String? bannerUrl,
    GameCategory? category,
    int? playerCount,
    int? minPlayers,
    int? maxPlayers,
    bool? isOnline,
    int? rating,
    List<String>? tags,
    String? gameUrl,
  }) {
    return GameModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      bannerUrl: bannerUrl ?? this.bannerUrl,
      category: category ?? this.category,
      playerCount: playerCount ?? this.playerCount,
      minPlayers: minPlayers ?? this.minPlayers,
      maxPlayers: maxPlayers ?? this.maxPlayers,
      isOnline: isOnline ?? this.isOnline,
      rating: rating ?? this.rating,
      tags: tags ?? this.tags,
      gameUrl: gameUrl ?? this.gameUrl,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    thumbnailUrl,
    bannerUrl,
    category,
    playerCount,
    minPlayers,
    maxPlayers,
    isOnline,
    rating,
    tags,
    gameUrl,
  ];
}