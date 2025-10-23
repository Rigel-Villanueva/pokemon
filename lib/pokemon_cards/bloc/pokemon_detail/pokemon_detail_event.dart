part of 'pokemon_detail_bloc.dart';

abstract class PokemonDetailEvent extends Equatable {
  const PokemonDetailEvent();

  @override
  List<Object> get props => [];
}

class FetchPokemonDetail extends PokemonDetailEvent {
  const FetchPokemonDetail(this.cardId);

  final String cardId;

  @override
  List<Object> get props => [cardId];
}
