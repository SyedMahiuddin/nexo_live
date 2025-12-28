// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GiftModel _$GiftModelFromJson(Map<String, dynamic> json) => GiftModel(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  iconUrl: json['iconUrl'] as String,
  animationUrl: json['animationUrl'] as String?,
  price: json['price'] as int,
  diamondPrice: json['diamondPrice'] as int? ?? 0,
  rarity: $enumDecode(_$GiftRarityEnumMap, json['rarity']),
  category: $enumDecode(_$GiftCategoryEnumMap, json['category']),
  isAnimated: json['isAnimated'] as bool? ?? false,
  isLimited: json['isLimited'] as bool? ?? false,
  quantity: json['quantity'] as int?,
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  effects: json['effects'] as Map<String, dynamic>?,
  tags:
  (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  popularity: json['popularity'] as int? ?? 0,
  isPremium: json['isPremium'] as bool? ?? false,
);

Map<String, dynamic> _$GiftModelToJson(GiftModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'iconUrl': instance.iconUrl,
  'animationUrl': instance.animationUrl,
  'price': instance.price,
  'diamondPrice': instance.diamondPrice,
  'rarity': _$GiftRarityEnumMap[instance.rarity]!,
  'category': _$GiftCategoryEnumMap[instance.category]!,
  'isAnimated': instance.isAnimated,
  'isLimited': instance.isLimited,
  'quantity': instance.quantity,
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'effects': instance.effects,
  'tags': instance.tags,
  'popularity': instance.popularity,
  'isPremium': instance.isPremium,
};

const _$GiftRarityEnumMap = {
  GiftRarity.common: 'common',
  GiftRarity.rare: 'rare',
  GiftRarity.epic: 'epic',
  GiftRarity.legendary: 'legendary',
};

const _$GiftCategoryEnumMap = {
  GiftCategory.emoji: 'emoji',
  GiftCategory.luxury: 'luxury',
  GiftCategory.vehicle: 'vehicle',
  GiftCategory.special: 'special',
  GiftCategory.animated: 'animated',
};