import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'user_model.dart';

part 'notification_model.g.dart';

enum NotificationType {
  @JsonValue('like')
  like,
  @JsonValue('comment')
  comment,
  @JsonValue('follow')
  follow,
  @JsonValue('gift')
  gift,
  @JsonValue('mention')
  mention,
  @JsonValue('system')
  system,
  @JsonValue('room_invite')
  roomInvite,
  @JsonValue('stream_start')
  streamStart,
}

@JsonSerializable(explicitToJson: true)
class NotificationModel extends Equatable {
  final String id;
  final NotificationType type;
  final String title;
  final String message;
  final UserModel? sender;
  final String? imageUrl;
  final Map<String, dynamic>? data;
  final bool isRead;
  final DateTime createdAt;
  final String? actionUrl;

  const NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    this.sender,
    this.imageUrl,
    this.data,
    this.isRead = false,
    required this.createdAt,
    this.actionUrl,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);

  NotificationModel copyWith({
    String? id,
    NotificationType? type,
    String? title,
    String? message,
    UserModel? sender,
    String? imageUrl,
    Map<String, dynamic>? data,
    bool? isRead,
    DateTime? createdAt,
    String? actionUrl,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      message: message ?? this.message,
      sender: sender ?? this.sender,
      imageUrl: imageUrl ?? this.imageUrl,
      data: data ?? this.data,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      actionUrl: actionUrl ?? this.actionUrl,
    );
  }

  @override
  List<Object?> get props => [
    id,
    type,
    title,
    message,
    sender,
    imageUrl,
    data,
    isRead,
    createdAt,
    actionUrl,
  ];
}