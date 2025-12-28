import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel extends Equatable {
  final String id;
  final String username;
  final String? displayName;
  final String? avatar;
  final String? bio;
  final String? gender;
  final int? age;
  final String? country;
  final String? countryCode;
  final int level;
  final bool isVerified;
  final bool isVip;
  final int followersCount;
  final int followingCount;
  final int friendsCount;
  final int visitorsCount;
  final bool isOnline;
  final DateTime? lastSeen;
  final DateTime createdAt;
  final int coins;
  final int diamonds;
  final String? work;
  final String? phoneNumber;
  final String? email;
  final List<String> badges;
  final int wealthLevel;
  final bool isPremium;

  const UserModel({
    required this.id,
    required this.username,
    this.displayName,
    this.avatar,
    this.bio,
    this.gender,
    this.age,
    this.country,
    this.countryCode,
    this.level = 1,
    this.isVerified = false,
    this.isVip = false,
    this.followersCount = 0,
    this.followingCount = 0,
    this.friendsCount = 0,
    this.visitorsCount = 0,
    this.isOnline = false,
    this.lastSeen,
    required this.createdAt,
    this.coins = 0,
    this.diamonds = 0,
    this.work,
    this.phoneNumber,
    this.email,
    this.badges = const [],
    this.wealthLevel = 0,
    this.isPremium = false,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserModel copyWith({
    String? id,
    String? username,
    String? displayName,
    String? avatar,
    String? bio,
    String? gender,
    int? age,
    String? country,
    String? countryCode,
    int? level,
    bool? isVerified,
    bool? isVip,
    int? followersCount,
    int? followingCount,
    int? friendsCount,
    int? visitorsCount,
    bool? isOnline,
    DateTime? lastSeen,
    DateTime? createdAt,
    int? coins,
    int? diamonds,
    String? work,
    String? phoneNumber,
    String? email,
    List<String>? badges,
    int? wealthLevel,
    bool? isPremium,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      country: country ?? this.country,
      countryCode: countryCode ?? this.countryCode,
      level: level ?? this.level,
      isVerified: isVerified ?? this.isVerified,
      isVip: isVip ?? this.isVip,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      friendsCount: friendsCount ?? this.friendsCount,
      visitorsCount: visitorsCount ?? this.visitorsCount,
      isOnline: isOnline ?? this.isOnline,
      lastSeen: lastSeen ?? this.lastSeen,
      createdAt: createdAt ?? this.createdAt,
      coins: coins ?? this.coins,
      diamonds: diamonds ?? this.diamonds,
      work: work ?? this.work,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      badges: badges ?? this.badges,
      wealthLevel: wealthLevel ?? this.wealthLevel,
      isPremium: isPremium ?? this.isPremium,
    );
  }

  @override
  List<Object?> get props => [
    id,
    username,
    displayName,
    avatar,
    bio,
    gender,
    age,
    country,
    countryCode,
    level,
    isVerified,
    isVip,
    followersCount,
    followingCount,
    friendsCount,
    visitorsCount,
    isOnline,
    lastSeen,
    createdAt,
    coins,
    diamonds,
    work,
    phoneNumber,
    email,
    badges,
    wealthLevel,
    isPremium,
  ];
}