import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'models/pokemon_card.dart';
// Impor model detail baru kita
import 'models/pokemon_card_detail.dart';

Future<List<PokemonCard>> fetchPokemonData() async {
  final response = await http.Client()
      .get(Uri.parse('https://api.tcgdex.net/v2/en/sets/sv03.5'));

  // Parsing the JSON in the background using compute()
  // to avoid app freeze while processing
  // See https://docs.flutter.dev/cookbook/networking/background-parsing
  return compute(
    parsePokemonCards,
    response.body,
  );
}

List<PokemonCard> parsePokemonCards(String responseBody) {
  final parsed = jsonDecode(responseBody) as Map<String, dynamic>;

  if (parsed.containsKey('cards') && parsed['cards'] is List) {
    final cardList = parsed['cards'] as List;
    return cardList
        .map<PokemonCard>((json) => PokemonCard.fromJson(json))
        .toList();
  } else {
    return [];
  }
}

Future<PokemonCardDetail> fetchPokemonCardDetail(String cardId) async {
  final response = await http.Client()
      .get(Uri.parse('https://api.tcgdex.net/v2/en/cards/$cardId'));

  if (response.statusCode == 200) {
    return compute(parsePokemonCardDetail, response.body);
  } else {
    throw Exception('Failed to load card details for $cardId');
  }
}

PokemonCardDetail parsePokemonCardDetail(String responseBody) {
  final parsed = jsonDecode(responseBody) as Map<String, dynamic>;
  return PokemonCardDetail.fromJson(parsed);
}