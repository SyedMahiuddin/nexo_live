import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'user_model.dart';

part 'room_model.g.dart';

enum RoomType {
  @JsonValue('video')
  video,
  @JsonValue('audio')
  audio
}

enum RoomCategory {
  @JsonValue('party')
  party,
  @JsonValue('music')
  music,
  @JsonValue('gaming')
  gaming,
  @JsonValue('talk')
  talk,
  @JsonValue('casual')
  casual,
  @JsonValue('loud')
  loud,
  @JsonValue('love')
  love,
}

@JsonSerializable(explicitToJson: true)
class RoomModel extends Equatable {
  final String id;
  final String name;
  final String? description;
  final String? welcomeMessage;
  final UserModel host;
  final RoomType type;
  final RoomCategory category;
  final String? thumbnail;
  final List<UserModel> participants;
  final List<UserModel> speakers;
  final List<String> moderatorIds;
  final int maxParticipants;
  final bool isPublic;
  final bool isLocked;
  final String? password;
  final DateTime createdAt;
  final Map<String, dynamic>? settings;
  final List<String> blockedUserIds;
  final int likeCount;
  final List<String> tags;

  const RoomModel({
    required this.id,
    required this.name,
    this.description,
    this.welcomeMessage,
    required this.host,
    required this.type,
    required this.category,
    this.thumbnail,
    this.participants = const [],
    this.speakers = const [],
    this.moderatorIds = const [],
    this.maxParticipants = 100,
    this.isPublic = true,
    this.isLocked = false,
    this.password,
    required this.createdAt,
    this.settings,
    this.blockedUserIds = const [],
    this.likeCount = 0,
    this.tags = const [],
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) =>
      _$RoomModelFromJson(json);

  Map<String, dynamic> toJson() => _$RoomModelToJson(this);

  int get participantCount => participants.length;
  int get speakerCount => speakers.length;
  bool get isFull => participants.length >= maxParticipants;

  RoomModel copyWith({
    String? id,
    String? name,
    String? description,
    String? welcomeMessage,
    UserModel? host,
    RoomType? type,
    RoomCategory? category,
    String? thumbnail,
    List<UserModel>? participants,
    List<UserModel>? speakers,
    List<String>? moderatorIds,
    int? maxParticipants,
    bool? isPublic,
    bool? isLocked,
    String? password,
    DateTime? createdAt,
    Map<String, dynamic>? settings,
    List<String>? blockedUserIds,
    int? likeCount,
    List<String>? tags,
  }) {
    return RoomModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      welcomeMessage: welcomeMessage ?? this.welcomeMessage,
      host: host ?? this.host,
      type: type ?? this.type,
      category: category ?? this.category,
      thumbnail: thumbnail ?? this.thumbnail,
      participants: participants ?? this.participants,
      speakers: speakers ?? this.speakers,
      moderatorIds: moderatorIds ?? this.moderatorIds,
      maxParticipants: maxParticipants ?? this.maxParticipants,
      isPublic: isPublic ?? this.isPublic,
      isLocked: isLocked ?? this.isLocked,
      password: password ?? this.password,
      createdAt: createdAt ?? this.createdAt,
      settings: settings ?? this.settings,
      blockedUserIds: blockedUserIds ?? this.blockedUserIds,
      likeCount: likeCount ?? this.likeCount,
      tags: tags ?? this.tags,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    welcomeMessage,
    host,
    type,
    category,
    thumbnail,
    participants,
    speakers,
    moderatorIds,
    maxParticipants,
    isPublic,
    isLocked,
    password,
    createdAt,
    settings,
    blockedUserIds,
    likeCount,
    tags,
  ];
}