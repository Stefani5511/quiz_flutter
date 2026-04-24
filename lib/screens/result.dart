import 'package:flutter/material.dart';

class Result extends StatelessWidget {
  final String nome;
  final int acertos;
  final int total;

  const Result({
    super.key,
    required this.nome,
    required this.acertos,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Parabéns $nome",
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            Text(
              "Você acertou $acertos de $total",
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Jogar novamente"),
            )
          ],
        ),
      ),
    );
  }
}