part of 'pokemon_detail_bloc.dart';

enum PokemonDetailStatus { initial, loading, success, failure }

class PokemonDetailState extends Equatable {
  const PokemonDetailState({
    this.status = PokemonDetailStatus.initial,
    this.pokemonCard,
  });

  final PokemonDetailStatus status;
  final PokemonCard? pokemonCard;

  PokemonDetailState copyWith({
    PokemonDetailStatus? status,
    PokemonCard? pokemonCard,
  }) {
    return PokemonDetailState(
      status: status ?? this.status,
      pokemonCard: pokemonCard ?? this.pokemonCard,
    );
  }

  @override
  List<Object?> get props => [status, pokemonCard];
}
