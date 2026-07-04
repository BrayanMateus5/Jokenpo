import 'package:flutter/material.dart';
import 'package:navegacao_flutter/screens/tela_inicial.dart';
import 'package:navegacao_flutter/screens/tela_jogo.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(MyApp());
}

final GoRouter _routes = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const tela_inicial()),

    GoRoute(
      path: '/tela_jogo/:nome',
      builder: (context, state) {
        final nome = state.pathParameters['nome'] ?? '';
        return TelaJogo(nome: nome);
      },
    ),
  ],
);

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SERÁ QUE VAI PO',
      theme: ThemeData(primarySwatch: Colors.blue),
      routerConfig: _routes,
    );
  }
}
