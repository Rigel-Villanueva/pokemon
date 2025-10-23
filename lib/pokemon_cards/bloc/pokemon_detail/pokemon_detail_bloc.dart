import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

part 'pokemon_detail_event.dart';
part 'pokemon_detail_state.dart';

class PokemonDetailBloc extends Bloc<PokemonDetailEvent, PokemonDetailState> {
  PokemonDetailBloc({required this.pokemonCardRepository})
      : super(const PokemonDetailState()) {
    on<FetchPokemonDetail>(_onFetchPokemonDetail);
  }

  final PokemonCardRepository pokemonCardRepository;

  Future<void> _onFetchPokemonDetail(
    FetchPokemonDetail event,
    Emitter<PokemonDetailState> emit,
  ) async {
    emit(state.copyWith(status: PokemonDetailStatus.loading));
    try {
      final pokemonCard =
          await pokemonCardRepository.getCardById(cardId: event.cardId);
      emit(state.copyWith(
        status: PokemonDetailStatus.success,
        pokemonCard: pokemonCard,
      ));
    } on Exception {
      emit(state.copyWith(status: PokemonDetailStatus.failure));
    }
  }
}
