import 'package:flutter/material.dart';
import 'package:reatividade_mixin/classes/counter_state.dart';
import 'package:reatividade_mixin/controllers/state_observable.dart';
import 'package:reatividade_mixin/mixins/change_state_mixin.dart';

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

class _MyHomePageState extends State<MyHomePage> with ChangeStateMixin {
  final counterState = CounterState();
  final observableCounter = StateObservable(0);

  @override
  initState() {
    useChangeState(counterState);
    useChangeState(observableCounter);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gerenciamento de estado')),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Valor do counterState: ${counterState.counter}'),
            ElevatedButton(
              onPressed: () {
                counterState.increment();
              },
              child: const Text('Incrementar'),
            ),
            Text('Valor do observableCounter: ${observableCounter.state}'),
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
