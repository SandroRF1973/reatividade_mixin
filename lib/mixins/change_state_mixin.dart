import 'package:flutter/material.dart';
import 'package:reatividade_mixin/controllers/change_state.dart';

mixin ChangeStateMixin<T extends StatefulWidget> on State<T> {
  late ChangeState? _changeState;

  void useChangeState(ChangeState changeState) {
    changeState.addListener(_callback);
    _changeState = changeState;
  }

  void _callback() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  dispose() {
    if (_changeState != null) _changeState?.removeListener(_callback);
    super.dispose();
  }
}
