// File baru ini memodelkan data 'attack' yang ada di API detail
class PokemonAttack {
  final String name;
  final String cost; // Direpresentasikan sebagai String, misal "Colorless, Colorless"
  final String damage;
  final String description;

  PokemonAttack({
    required this.name,
    required this.cost,
    required this.damage,
    required this.description,
  });

  factory PokemonAttack.fromJson(Map<String, dynamic> json) {
    // Menggabungkan 'cost' (list of strings) menjadi satu string
    String costString = (json['cost'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .join(', ');

    return PokemonAttack(
      name: json['name'] ?? 'Unknown Attack',
      cost: costString.isEmpty ? 'No Cost' : costString,
      damage: json['damage']?.toString() ?? '',
      description: json['text'] ?? '', // API menggunakan 'text' untuk deskripsi
    );
  }
}