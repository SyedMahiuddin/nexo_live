// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) => MessageModel(
  id: json['id'] as String,
  conversationId: json['conversationId'] as String,
  sender: UserModel.fromJson(json['sender'] as Map<String, dynamic>),
  recipientId: json['recipientId'] as String?,
  type: $enumDecode(_$MessageTypeEnumMap, json['type']),
  content: json['content'] as String,
  status: $enumDecodeNullable(_$MessageStatusEnumMap, json['status']) ??
      MessageStatus.sent,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  readAt: json['readAt'] == null
      ? null
      : DateTime.parse(json['readAt'] as String),
  isDeleted: json['isDeleted'] as bool? ?? false,
  replyToId: json['replyToId'] as String?,
  metadata: json['metadata'] as Map<String, dynamic>?,
  mentions: (json['mentions'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList() ??
      const [],
  attachmentUrl: json['attachmentUrl'] as String?,
  thumbnailUrl: json['thumbnailUrl'] as String?,
);

Map<String, dynamic> _$MessageModelToJson(MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'conversationId': instance.conversationId,
      'sender': instance.sender.toJson(),
      'recipientId': instance.recipientId,
      'type': _$MessageTypeEnumMap[instance.type]!,
      'content': instance.content,
      'status': _$MessageStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'readAt': instance.readAt?.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'replyToId': instance.replyToId,
      'metadata': instance.metadata,
      'mentions': instance.mentions,
      'attachmentUrl': instance.attachmentUrl,
      'thumbnailUrl': instance.thumbnailUrl,
    };

const _$MessageTypeEnumMap = {
  MessageType.text: 'text',
  MessageType.image: 'image',
  MessageType.audio: 'audio',
  MessageType.video: 'video',
  MessageType.gift: 'gift',
  MessageType.system: 'system',
  MessageType.sticker: 'sticker',
};

const _$MessageStatusEnumMap = {
  MessageStatus.sending: 'sending',
  MessageStatus.sent: 'sent',
  MessageStatus.delivered: 'delivered',
  MessageStatus.read: 'read',
  MessageStatus.failed: 'failed',
};