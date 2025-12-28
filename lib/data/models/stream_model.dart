import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'user_model.dart';

part 'stream_model.g.dart';

enum StreamType {
  @JsonValue('video')
  video,
  @JsonValue('audio')
  audio
}

enum StreamStatus {
  @JsonValue('live')
  live,
  @JsonValue('ended')
  ended,
  @JsonValue('scheduled')
  scheduled,
}

@JsonSerializable(explicitToJson: true)
class StreamModel extends Equatable {
  final String id;
  final UserModel creator;
  final String title;
  final String? description;
  final String? thumbnail;
  final StreamType type;
  final StreamStatus status;
  final bool isLive;
  final int viewerCount;
  final int likeCount;
  final int commentCount;
  final int giftCount;
  final int shareCount;
  final List<String> tags;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? streamUrl;
  final bool isPrivate;
  final int maxViewers;
  final String? category;

  const StreamModel({
    required this.id,
    required this.creator,
    required this.title,
    this.description,
    this.thumbnail,
    required this.type,
    this.status = StreamStatus.live,
    this.isLive = true,
    this.viewerCount = 0,
    this.likeCount = 0,
    this.commentCount = 0,
    this.giftCount = 0,
    this.shareCount = 0,
    this.tags = const [],
    required this.startedAt,
    this.endedAt,
    this.streamUrl,
    this.isPrivate = false,
    this.maxViewers = 1000,
    this.category,
  });

  factory StreamModel.fromJson(Map<String, dynamic> json) =>
      _$StreamModelFromJson(json);

  Map<String, dynamic> toJson() => _$StreamModelToJson(this);

  StreamModel copyWith({
    String? id,
    UserModel? creator,
    String? title,
    String? description,
    String? thumbnail,
    StreamType? type,
    StreamStatus? status,
    bool? isLive,
    int? viewerCount,
    int? likeCount,
    int? commentCount,
    int? giftCount,
    int? shareCount,
    List<String>? tags,
    DateTime? startedAt,
    DateTime? endedAt,
    String? streamUrl,
    bool? isPrivate,
    int? maxViewers,
    String? category,
  }) {
    return StreamModel(
      id: id ?? this.id,
      creator: creator ?? this.creator,
      title: title ?? this.title,
      description: description ?? this.description,
      thumbnail: thumbnail ?? this.thumbnail,
      type: type ?? this.type,
      status: status ?? this.status,
      isLive: isLive ?? this.isLive,
      viewerCount: viewerCount ?? this.viewerCount,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      giftCount: giftCount ?? this.giftCount,
      shareCount: shareCount ?? this.shareCount,
      tags: tags ?? this.tags,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      streamUrl: streamUrl ?? this.streamUrl,
      isPrivate: isPrivate ?? this.isPrivate,
      maxViewers: maxViewers ?? this.maxViewers,
      category: category ?? this.category,
    );
  }

  @override
  List<Object?> get props => [
    id,
    creator,
    title,
    description,
    thumbnail,
    type,
    status,
    isLive,
    viewerCount,
    likeCount,
    commentCount,
    giftCount,
    shareCount,
    tags,
    startedAt,
    endedAt,
    streamUrl,
    isPrivate,
    maxViewers,
    category,
  ];
}