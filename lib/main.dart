import 'package:flutter/material.dart';
import 'package:reatividade_mixin/builders/observable_state_builder.dart';
import 'package:reatividade_mixin/controllers/state_observable.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final observableCounter = StateObservable(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gerenciamento de estado')),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ObservableStateBuilder(
              stateObservable: observableCounter,
              listener: (context, state) {
                ScaffoldMessenger.of(context).removeCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Valor do counter: $state')));
              },
              buildWhen: (oldState, newState) {
                return newState % 2 == 0;
              },
              builder: (context, state, child) {
                return Text('Valor do counterState: $state');
              },
            ),
            ElevatedButton(
              onPressed: () {
                observableCounter.state++;
              },
              child: const Text('Incrementar'),
            ),
          ],
        ),
      ),
    );
  }
}
