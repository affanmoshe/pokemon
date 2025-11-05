import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils.dart';
import '../models/pokemon_card_detail.dart';
import '../models/pokemon_attack.dart'; // import attack detail
import '../widgets/custom_image_network.dart';
import '../models/pokemon_card.dart';

class PokemonScreen extends StatefulWidget {
  final PokemonCard pokemon; 

  const PokemonScreen({super.key, required this.pokemon});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  late Future<PokemonCardDetail> _cardDetailFuture;

  @override
  void initState() {
    super.initState();
    _cardDetailFuture = fetchPokemonCardDetail(widget.pokemon.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pokemon.name),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: Theme.of(context).iconTheme,
      ),
      body: FutureBuilder<PokemonCardDetail>(
        future: _cardDetailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text('Gagal memuat detail: ${snapshot.error}'),
              ),
            );
          }

          if (snapshot.hasData) {
            final detailedCard = snapshot.data!;

            return Animate(
              effects: const [FadeEffect(duration: Duration(milliseconds: 300))],
              child: ListView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: CustomImageNetwork(
                      imageUrl: detailedCard.imageHigh,
                    ),
                  ),
                  const SizedBox(height: 16),

                  Card(
                    elevation: 2.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInfoRow('Name', detailedCard.name),
                          _buildInfoRow(
                              'HP', detailedCard.hp?.toString() ?? 'N/A'),
                          _buildInfoRow(
                              'Type(s)', detailedCard.types.join(', ')),
                          _buildInfoRow(
                              'Rarity', detailedCard.rarity ?? 'Unknown'),
                          _buildInfoRow('Illustrator',
                              detailedCard.illustrator ?? 'Unknown'),
                          _buildInfoRow(
                              'Stage', detailedCard.stage ?? 'N/A'),
                          const Divider(height: 24, thickness: 1),
                          _buildInfoRow(
                              'Set Number', '#${detailedCard.localId}'),
                          _buildInfoRow('Global ID', detailedCard.id),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildAttacksSection(detailedCard.attacks),

                  const SizedBox(height: 24),
                ],
              ),
            );
          }

          return const Center(child: Text('Data tidak ditemukan.'));
        },
      ),
    );
  }

  Widget _buildAttacksSection(List<PokemonAttack> attacks) {
    if (attacks.isEmpty) {
      return const SizedBox.shrink(); 
    }

    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Attacks',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Divider(height: 16, thickness: 1),
            ...attacks.map((attack) => _buildAttackItem(attack)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildAttackItem(PokemonAttack attack) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  attack.name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                attack.damage,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Text(
            'Cost: ${attack.cost}',
            style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Text(
            attack.description,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}