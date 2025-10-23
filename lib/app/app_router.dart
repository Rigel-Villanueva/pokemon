import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pokecard_dex/pokemon_cards/view/cards_page.dart';
import 'package:pokecard_dex/pokemon_cards/view/pokemon_detail_page.dart';

final GoRouter router = GoRouter(
  routes: <GoRoute>[
    GoRoute(
      routes: <GoRoute>[
        GoRoute(
          path: 'pokemon/:cardId',
          builder: (BuildContext context, GoRouterState state) {
            return PokemonDetailPage(cardId: state.pathParameters['cardId']!);
          },
        ),
      ],
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const CardsPage();
      },
    ),
  ],
);
