import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class tela_inicial extends StatelessWidget {
  const tela_inicial({super.key});

  @override
  Widget build(BuildContext context) {
    final nomeController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tela Inicial'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: nomeController,
              decoration: InputDecoration(hintText: 'Digite seu nome'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = nomeController.text.trim();
                if (name.isEmpty) return;
                context.go('/tela_jogo/$name');
              },
              child: Text("jogar"),
            ),
          ],
        ),
      ),
    );
  }
}
