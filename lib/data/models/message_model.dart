import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'user_model.dart';

part 'message_model.g.dart';

enum MessageType {
  @JsonValue('text')
  text,
  @JsonValue('image')
  image,
  @JsonValue('audio')
  audio,
  @JsonValue('video')
  video,
  @JsonValue('gift')
  gift,
  @JsonValue('system')
  system,
  @JsonValue('sticker')
  sticker,
}

enum MessageStatus {
  @JsonValue('sending')
  sending,
  @JsonValue('sent')
  sent,
  @JsonValue('delivered')
  delivered,
  @JsonValue('read')
  read,
  @JsonValue('failed')
  failed,
}

@JsonSerializable(explicitToJson: true)
class MessageModel extends Equatable {
  final String id;
  final String conversationId;
  final UserModel sender;
  final String? recipientId;
  final MessageType type;
  final String content;
  final MessageStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? readAt;
  final bool isDeleted;
  final String? replyToId;
  final Map<String, dynamic>? metadata;
  final List<String> mentions;
  final String? attachmentUrl;
  final String? thumbnailUrl;

  const MessageModel({
    required this.id,
    required this.conversationId,
    required this.sender,
    this.recipientId,
    required this.type,
    required this.content,
    this.status = MessageStatus.sent,
    required this.createdAt,
    this.updatedAt,
    this.readAt,
    this.isDeleted = false,
    this.replyToId,
    this.metadata,
    this.mentions = const [],
    this.attachmentUrl,
    this.thumbnailUrl,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$MessageModelToJson(this);

  bool get isRead => status == MessageStatus.read;
  bool get isSent => status == MessageStatus.sent || status == MessageStatus.delivered || status == MessageStatus.read;

  MessageModel copyWith({
    String? id,
    String? conversationId,
    UserModel? sender,
    String? recipientId,
    MessageType? type,
    String? content,
    MessageStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? readAt,
    bool? isDeleted,
    String? replyToId,
    Map<String, dynamic>? metadata,
    List<String>? mentions,
    String? attachmentUrl,
    String? thumbnailUrl,
  }) {
    return MessageModel(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      sender: sender ?? this.sender,
      recipientId: recipientId ?? this.recipientId,
      type: type ?? this.type,
      content: content ?? this.content,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      readAt: readAt ?? this.readAt,
      isDeleted: isDeleted ?? this.isDeleted,
      replyToId: replyToId ?? this.replyToId,
      metadata: metadata ?? this.metadata,
      mentions: mentions ?? this.mentions,
      attachmentUrl: attachmentUrl ?? this.attachmentUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
    );
  }

  @override
  List<Object?> get props => [
    id,
    conversationId,
    sender,
    recipientId,
    type,
    content,
    status,
    createdAt,
    updatedAt,
    readAt,
    isDeleted,
    replyToId,
    metadata,
    mentions,
    attachmentUrl,
    thumbnailUrl,
  ];
}