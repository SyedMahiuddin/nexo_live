// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String,
  username: json['username'] as String,
  displayName: json['displayName'] as String?,
  avatar: json['avatar'] as String?,
  bio: json['bio'] as String?,
  gender: json['gender'] as String?,
  age: json['age'] as int?,
  country: json['country'] as String?,
  countryCode: json['countryCode'] as String?,
  level: json['level'] as int? ?? 1,
  isVerified: json['isVerified'] as bool? ?? false,
  isVip: json['isVip'] as bool? ?? false,
  followersCount: json['followersCount'] as int? ?? 0,
  followingCount: json['followingCount'] as int? ?? 0,
  friendsCount: json['friendsCount'] as int? ?? 0,
  visitorsCount: json['visitorsCount'] as int? ?? 0,
  isOnline: json['isOnline'] as bool? ?? false,
  lastSeen: json['lastSeen'] == null
      ? null
      : DateTime.parse(json['lastSeen'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  coins: json['coins'] as int? ?? 0,
  diamonds: json['diamonds'] as int? ?? 0,
  work: json['work'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
  email: json['email'] as String?,
  badges: (json['badges'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList() ??
      const [],
  wealthLevel: json['wealthLevel'] as int? ?? 0,
  isPremium: json['isPremium'] as bool? ?? false,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'displayName': instance.displayName,
  'avatar': instance.avatar,
  'bio': instance.bio,
  'gender': instance.gender,
  'age': instance.age,
  'country': instance.country,
  'countryCode': instance.countryCode,
  'level': instance.level,
  'isVerified': instance.isVerified,
  'isVip': instance.isVip,
  'followersCount': instance.followersCount,
  'followingCount': instance.followingCount,
  'friendsCount': instance.friendsCount,
  'visitorsCount': instance.visitorsCount,
  'isOnline': instance.isOnline,
  'lastSeen': instance.lastSeen?.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'coins': instance.coins,
  'diamonds': instance.diamonds,
  'work': instance.work,
  'phoneNumber': instance.phoneNumber,
  'email': instance.email,
  'badges': instance.badges,
  'wealthLevel': instance.wealthLevel,
  'isPremium': instance.isPremium,
};