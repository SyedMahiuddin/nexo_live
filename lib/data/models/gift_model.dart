import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gift_model.g.dart';

enum GiftRarity {
  @JsonValue('common')
  common,
  @JsonValue('rare')
  rare,
  @JsonValue('epic')
  epic,
  @JsonValue('legendary')
  legendary,
}

enum GiftCategory {
  @JsonValue('emoji')
  emoji,
  @JsonValue('luxury')
  luxury,
  @JsonValue('vehicle')
  vehicle,
  @JsonValue('special')
  special,
  @JsonValue('animated')
  animated,
}

@JsonSerializable()
class GiftModel extends Equatable {
  final String id;
  final String name;
  final String description;
  final String iconUrl;
  final String? animationUrl;
  final int price;
  final int diamondPrice;
  final GiftRarity rarity;
  final GiftCategory category;
  final bool isAnimated;
  final bool isLimited;
  final int? quantity;
  final DateTime? expiresAt;
  final Map<String, dynamic>? effects;
  final List<String> tags;
  final int popularity;
  final bool isPremium;

  const GiftModel({
    required this.id,
    required this.name,
    required this.description,
    required this.iconUrl,
    this.animationUrl,
    required this.price,
    this.diamondPrice = 0,
    required this.rarity,
    required this.category,
    this.isAnimated = false,
    this.isLimited = false,
    this.quantity,
    this.expiresAt,
    this.effects,
    this.tags = const [],
    this.popularity = 0,
    this.isPremium = false,
  });

  factory GiftModel.fromJson(Map<String, dynamic> json) =>
      _$GiftModelFromJson(json);

  Map<String, dynamic> toJson() => _$GiftModelToJson(this);

  GiftModel copyWith({
    String? id,
    String? name,
    String? description,
    String? iconUrl,
    String? animationUrl,
    int? price,
    int? diamondPrice,
    GiftRarity? rarity,
    GiftCategory? category,
    bool? isAnimated,
    bool? isLimited,
    int? quantity,
    DateTime? expiresAt,
    Map<String, dynamic>? effects,
    List<String>? tags,
    int? popularity,
    bool? isPremium,
  }) {
    return GiftModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      iconUrl: iconUrl ?? this.iconUrl,
      animationUrl: animationUrl ?? this.animationUrl,
      price: price ?? this.price,
      diamondPrice: diamondPrice ?? this.diamondPrice,
      rarity: rarity ?? this.rarity,
      category: category ?? this.category,
      isAnimated: isAnimated ?? this.isAnimated,
      isLimited: isLimited ?? this.isLimited,
      quantity: quantity ?? this.quantity,
      expiresAt: expiresAt ?? this.expiresAt,
      effects: effects ?? this.effects,
      tags: tags ?? this.tags,
      popularity: popularity ?? this.popularity,
      isPremium: isPremium ?? this.isPremium,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    iconUrl,
    animationUrl,
    price,
    diamondPrice,
    rarity,
    category,
    isAnimated,
    isLimited,
    quantity,
    expiresAt,
    effects,
    tags,
    popularity,
    isPremium,
  ];
}