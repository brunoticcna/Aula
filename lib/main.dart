import 'package:flutter/material.dart';
import 'package:myapp/src/data/model/counter_model.dart';
import 'package:myapp/src/ui/controller/counter_controller.dart';
import 'package:myapp/src/ui/counter_view.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // A classe principal do aplicativo, onde as camadas são "montadas".
    // Instanciamos o Model e o Controller aqui.
    final counterModel = CounterModel();
    final counterController = CounterController(model: counterModel);

    return MaterialApp(
      title: 'Contador MVC',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // A View (CounterView) é a tela que o usuário vê.
      // Passamos o Controller para que a View possa interagir com ele.
      home: CounterView(controller: counterController),
    );
  }
}