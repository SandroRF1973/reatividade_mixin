import 'package:reatividade_mixin/controllers/change_state.dart';

class CounterState extends ChangeState {
  int _counter = 0;
  int get counter => _counter;

  void increment() {
    _counter++;
    notifyCallback();
  }
}
