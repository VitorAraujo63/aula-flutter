import 'package:flutter/material.dart';

void main() {
  runApp(CartaoApp());
}

class TelaCartao extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cartão de aniversario"),
        // Aqui usamos uma cor de fundo proveniente do tema do app
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/cartao.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(child: Mensagem(
          mensagem: "Feliz Natal!",
          remetente: "Papai Noel",
          )),
      ),
    );
  }
}

class CartaoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Cartão de Aniversario",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
      ),
      home: TelaCartao(),
    );
  }
}

class Mensagem extends StatelessWidget {
  String mensagem;
  String remetente;

  Mensagem({super.key, required this.mensagem, required this.remetente});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "${mensagem}!!!",
          style: TextStyle(fontSize: 30, color: Colors.deepPurple),
          textAlign: TextAlign.center,
        ),
        Text(
          "Do seu amigo, ${remetente}",
          style: TextStyle(fontSize: 20),
          textAlign: TextAlign.end,
        ),
      ],
    );
  }
}
