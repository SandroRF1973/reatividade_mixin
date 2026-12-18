import 'package:flutter/material.dart';
import 'package:reatividade_mixin/controllers/change_state.dart';

mixin ChangeStateMixin<T extends StatefulWidget> on State<T> {
  final List<ChangeState> _changeStates = [];

  void useChangeState(ChangeState changeState) {
    changeState.addListener(_callback);
    _changeStates.add(changeState);
  }

  void _callback() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    for (ChangeState changeState in _changeStates) {
      changeState.removeListener(_callback);
    }
    super.dispose();
  }
}
