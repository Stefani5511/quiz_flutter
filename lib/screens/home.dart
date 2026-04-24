import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'result.dart';

class Home extends StatefulWidget {
  final String nome;

  const Home({super.key, required this.nome});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List perguntas = [];
  int index = 0;
  int acertos = 0;
  String? selecionada;

  @override
  void initState() {
    super.initState();
    carregar();
  }

  Future<void> carregar() async {
    final data =
        await rootBundle.loadString('assets/mockup/perguntas.json');

    setState(() {
      perguntas = json.decode(data);
    });
  }

  void proxima() {
    if (selecionada != null) {
      int correta = perguntas[index]["correta"] - 1;

      if (perguntas[index]["respostas"][correta] == selecionada) {
        acertos++;
      }

      if (index < perguntas.length - 1) {
        setState(() {
          index++;
          selecionada = null;
        });
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => Result(
              nome: widget.nome,
              acertos: acertos,
              total: perguntas.length,
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (perguntas.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final pergunta = perguntas[index];

    return Scaffold(
      appBar: AppBar(
        title: Text("Olá, ${widget.nome}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              pergunta["pergunta"],
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),

            ...pergunta["respostas"].map<Widget>((resp) {
              return RadioListTile<String>(
                title: Text(resp),
                value: resp,
                groupValue: selecionada,
                onChanged: (value) {
                  setState(() {
                    selecionada = value;
                  });
                },
              );
            }).toList(),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: proxima,
              child: const Text("Próxima"),
            )
          ],
        ),
      ),
    );
  }
}