import 'package:flutter/material.dart';
import 'home.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  final TextEditingController controller = TextEditingController();
  double opacity = 0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        opacity = 1;
      });
    });
  }

  void iniciar() {
    if (controller.text.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => Home(nome: controller.text),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedOpacity(
        duration: const Duration(seconds: 2),
        opacity: opacity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                Image.asset(
                  'assets/icon.png',
                  width: 120,
                  height: 120,
                ),

                const SizedBox(height: 20),

                const Text(
                  "Quiz de Biologia",
                  style: TextStyle(fontSize: 28),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    labelText: "Digite seu nome",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: iniciar,
                  child: const Text("Iniciar"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}