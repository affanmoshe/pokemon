// Ini adalah model baru Anda untuk API detail
import 'pokemon_attack.dart';

class PokemonCardDetail {
  final String id;
  final String name;
  final String imageHigh;
  final String localId;
  final int? hp;
  final List<String> types;
  final String? rarity;
  final String? illustrator;
  final String? stage;
  final List<PokemonAttack> attacks;
  // Anda bisa tambahkan 'weaknesses', 'resistances', dll di sini

  PokemonCardDetail({
    required this.id,
    required this.name,
    required this.imageHigh,
    required this.localId,
    this.hp,
    this.types = const [],
    this.rarity,
    this.illustrator,
    this.stage,
    this.attacks = const [],
  });

  factory PokemonCardDetail.fromJson(Map<String, dynamic> json) {
    // API Detail memiliki 'image' di root, tidak seperti API Set
    String imageBaseUrl = json['image'] ?? '';
    String highResImage = imageBaseUrl.isNotEmpty ? '$imageBaseUrl/high.png' : '';

    List<String> cardTypes = (json['types'] as List<dynamic>? ?? [])
        .map((type) => type.toString())
        .toList();

    List<PokemonAttack> cardAttacks = (json['attacks'] as List<dynamic>? ?? [])
        .map((attack) => PokemonAttack.fromJson(attack))
        .toList();

    return PokemonCardDetail(
      id: json['id'] ?? 'unknown_id',
      name: json['name'] ?? 'Unknown Name',
      imageHigh: highResImage,
      localId: json['localId'] ?? '??',
      hp: json['hp'] as int?,
      types: cardTypes,
      rarity: json['rarity'] as String?,
      illustrator: json['illustrator'] as String?,
      stage: json['stage'] as String?,
      attacks: cardAttacks,
    );
  }
}