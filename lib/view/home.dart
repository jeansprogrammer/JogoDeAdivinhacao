import 'package:flutter/material.dart';

class GuessGame extends StatelessWidget {
  const GuessGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jogo de Adivinhação',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const GuessPage(),
    );
  }
}

class GuessPage extends StatefulWidget {
  const GuessPage({super.key});

  @override
  State<GuessPage> createState() => _GuessPageState();
}

class _GuessPageState extends State<GuessPage> {
  int min = 0;
  int max = 100;
  int guess = 50;
  int attempts = 1;
  bool gameOver = false;

  void _higher() {
    setState(() {
      min = guess + 1;
      _makeGuess();
    });
  }

  void _lower() {
    setState(() {
      max = guess - 1;
      _makeGuess();
    });
  }

  void _correct() {
    setState(() {
      gameOver = true;
    });
  }

  void _makeGuess() {
    if (min > max) {
      // Caso o usuário erre a lógica (inconsistência)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Hmm... parece que algo deu errado! ")),
      );
      return;
    }

    guess = ((min + max) / 2).floor();
    attempts++;
  }

  void _reset() {
    setState(() {
      min = 0;
      max = 100;
      guess = 50;
      attempts = 1;
      gameOver = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        title: const Text("Jogo de Adivinhação"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: gameOver
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.emoji_events, color: Colors.amber, size: 100),
                  Text(
                    "Acertei!",
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Foram necessárias $attempts tentativas.",
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: _reset,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Jogar novamente",
                      style: TextStyle(fontSize: 22, color: Colors.white),
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "O número é...",
                    style: TextStyle(fontSize: 24),
                  ),
                  Text(
                    "$guess",
                    style: const TextStyle(
                      fontSize: 80,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        ElevatedButton(
                          onPressed: _higher,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orangeAccent,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            minimumSize: const Size(double.infinity, 70),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: const Text("Maior",
                              style: TextStyle(fontSize: 26, color: Colors.white)),
                        ),
                        const SizedBox(height: 15),
                        ElevatedButton(
                          onPressed: _lower,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            minimumSize: const Size(double.infinity, 70),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: const Text("Menor",
                              style: TextStyle(fontSize: 26, color: Colors.white)),
                        ),
                        const SizedBox(height: 15),
                        ElevatedButton(
                          onPressed: _correct,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            minimumSize: const Size(double.infinity, 70),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: const Text("Acertou!",
                              style: TextStyle(fontSize: 26, color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
