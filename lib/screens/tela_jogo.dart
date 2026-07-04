import 'dart:math';
import 'package:flutter/material.dart';

class TelaJogo extends StatefulWidget {
  final String? nome;

  const TelaJogo({super.key, this.nome});

  @override
  State<TelaJogo> createState() => _TelaJogoState();
}

class _TelaJogoState extends State<TelaJogo> {
  final Map<String, String> _images = {
    'pedra': 'assets/preda.jpg',
    'papel': 'assets/papel.jpg',
    'tesoura': 'assets/tresora.jpg',
  };

  int _vitoria = 0;
  int _derrota = 0;
  int _empate = 0;
  String _mensagem = 'Escolha uma opção:';

  void _jogar(String escolhaUsuario) {
    final jogadas = _images.keys.toList();
    final escolhaComputador = jogadas[Random().nextInt(jogadas.length)];

    final resultado = _decidirResultado(escolhaUsuario, escolhaComputador);

    setState(() {
      switch (resultado) {
        case 'vitória':
          _vitoria++;
          _mensagem = 'Você venceu! $escolhaUsuario vence $escolhaComputador:';
          break;
        case 'derrota':
          _derrota++;
          _mensagem =
              'Você perdeu! $escolhaComputador vence $escolhaUsuario, Escolha novamente:';
          break;
        case 'empate':
          _empate++;
          _mensagem =
              'Empate! A máquina escolheu $escolhaComputador. Escolha novamente:';
          break;
      }
    });
  }

  String _decidirResultado(String escolhaUsuario, String escolhaComputador) {
    if (escolhaUsuario == escolhaComputador) {
      return 'empate';
    } else if ((escolhaUsuario == 'pedra' && escolhaComputador == 'tesoura') ||
        (escolhaUsuario == 'papel' && escolhaComputador == 'pedra') ||
        (escolhaUsuario == 'tesoura' && escolhaComputador == 'papel')) {
      return 'vitória';
    } else {
      return 'derrota';
    }
  }

  @override
  Widget build(BuildContext context) {
    final nome = widget.nome ?? 'Jogador';
    return Scaffold(
      appBar: AppBar(
        title: Text('Segunda tela'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 21, 245),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Bem-vindo, $nome!', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Text(
              _mensagem,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _images.entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: InkWell(
                    onTap: () => _jogar(entry.key),
                    child: Column(
                      children: [
                        Image.asset(entry.value, width: 90, height: 90),
                        Text(entry.key),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            Text('Vitórias: $_vitoria'),
            Text('Derrotas: $_derrota'),
            Text('Empates: $_empate'),
          ],
        ),
      ),
    );
  }
}
