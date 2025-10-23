import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_detail/pokemon_detail_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/data/repositories/pokemon_card_repository_impl.dart';

class PokemonDetailPage extends StatelessWidget {
  const PokemonDetailPage({super.key, required this.cardId});

  final String cardId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PokemonDetailBloc(
        pokemonCardRepository: PokemonCardRepositoryImpl(),
      )..add(FetchPokemonDetail(cardId)),
      child: const PokemonDetailView(),
    );
  }
}

class PokemonDetailView extends StatelessWidget {
  const PokemonDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokemon Card Details'),
      ),
      body: BlocBuilder<PokemonDetailBloc, PokemonDetailState>(
        builder: (context, state) {
          switch (state.status) {
            case PokemonDetailStatus.initial:
            case PokemonDetailStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case PokemonDetailStatus.failure:
              return const Center(child: Text('Failed to load pokemon card'));
            case PokemonDetailStatus.success:
              final card = state.pokemonCard!;
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(card.imageUrl, height: 300),
                    const SizedBox(height: 16),
                    Text(card.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('HP: ${card.hp ?? 'N/A'}'),
                    Text('Supertype: ${card.supertype ?? 'N/A'}'),
                    Text('Subtype: ${card.subtype ?? 'N/A'}'),
                  ],
                ),
              );
          }
        },
      ),
    );
  }
}
