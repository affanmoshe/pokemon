class PokemonAttack {
  final String name;
  final String cost;
  final String damage;
  final String description;

  PokemonAttack({
    required this.name,
    required this.cost,
    required this.damage,
    required this.description,
  });

  factory PokemonAttack.fromJson(Map<String, dynamic> json) {
    String costString = (json['cost'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .join(', ');

    return PokemonAttack(
      name: json['name'] ?? 'Unknown Attack',
      cost: costString.isEmpty ? 'No Cost' : costString,
      damage: json['damage']?.toString() ?? '',
      description: json['text'] ?? '', 
    );
  }
}