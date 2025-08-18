// lib/ui/pages/counter_view.dart

import 'package:flutter/material.dart';
import 'package:myapp/src/ui/controller/counter_controller.dart';

class CounterView extends StatefulWidget {
  final CounterController controller;

  const CounterView({super.key, required this.controller});

  @override
  State<CounterView> createState() => _CounterViewState();
}

class _CounterViewState extends State<CounterView> {
  // Chamamos o setState() para que a tela seja reconstruída
  // sempre que o valor do contador mudar.
  void _updateView() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador MVC'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Você pressionou o botão esta quantidade de vezes:',
            ),
            Text(
              // A View acessa o valor do contador através do Controller
              '${widget.controller.counterValue}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // A View chama a lógica do Controller.
          // O Controller irá atualizar o Model.
          widget.controller.incrementCounter();
          
          // E, em seguida, atualizamos a View.
          _updateView();
        },
        tooltip: 'Incrementar',
        child: const Icon(Icons.add),
      ),
    );
  }
}