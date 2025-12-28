import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'user_model.dart';

part 'event_model.g.dart';

enum EventType {
  @JsonValue('competition')
  competition,
  @JsonValue('party')
  party,
  @JsonValue('tournament')
  tournament,
  @JsonValue('special')
  special,
}

enum EventStatus {
  @JsonValue('upcoming')
  upcoming,
  @JsonValue('live')
  live,
  @JsonValue('ended')
  ended,
}

@JsonSerializable(explicitToJson: true)
class EventModel extends Equatable {
  final String id;
  final String title;
  final String description;
  final String? bannerUrl;
  final String? thumbnailUrl;
  final EventType type;
  final EventStatus status;
  final DateTime startTime;
  final DateTime endTime;
  final UserModel? host;
  final List<UserModel> participants;
  final int maxParticipants;
  final int prizePool;
  final Map<String, dynamic>? prizes;
  final List<String> rules;
  final Map<String, dynamic>? settings;
  final bool isPublic;
  final int participantCount;
  final List<String> tags;

  const EventModel({
    required this.id,
    required this.title,
    required this.description,
    this.bannerUrl,
    this.thumbnailUrl,
    required this.type,
    required this.status,
    required this.startTime,
    required this.endTime,
    this.host,
    this.participants = const [],
    this.maxParticipants = 100,
    this.prizePool = 0,
    this.prizes,
    this.rules = const [],
    this.settings,
    this.isPublic = true,
    this.participantCount = 0,
    this.tags = const [],
  });

  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);

  Map<String, dynamic> toJson() => _$EventModelToJson(this);

  bool get isLive => status == EventStatus.live;
  bool get isUpcoming => status == EventStatus.upcoming;
  bool get hasEnded => status == EventStatus.ended;
  bool get isFull => participantCount >= maxParticipants;

  EventModel copyWith({
    String? id,
    String? title,
    String? description,
    String? bannerUrl,
    String? thumbnailUrl,
    EventType? type,
    EventStatus? status,
    DateTime? startTime,
    DateTime? endTime,
    UserModel? host,
    List<UserModel>? participants,
    int? maxParticipants,
    int? prizePool,
    Map<String, dynamic>? prizes,
    List<String>? rules,
    Map<String, dynamic>? settings,
    bool? isPublic,
    int? participantCount,
    List<String>? tags,
  }) {
    return EventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      bannerUrl: bannerUrl ?? this.bannerUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      type: type ?? this.type,
      status: status ?? this.status,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      host: host ?? this.host,
      participants: participants ?? this.participants,
      maxParticipants: maxParticipants ?? this.maxParticipants,
      prizePool: prizePool ?? this.prizePool,
      prizes: prizes ?? this.prizes,
      rules: rules ?? this.rules,
      settings: settings ?? this.settings,
      isPublic: isPublic ?? this.isPublic,
      participantCount: participantCount ?? this.participantCount,
      tags: tags ?? this.tags,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    bannerUrl,
    thumbnailUrl,
    type,
    status,
    startTime,
    endTime,
    host,
    participants,
    maxParticipants,
    prizePool,
    prizes,
    rules,
    settings,
    isPublic,
    participantCount,
    tags,
  ];
}