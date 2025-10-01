import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_secure_storage/state/test_change_notifier.dart';

class TextFieldModel extends StatelessWidget {
  const TextFieldModel({super.key});

  @override
  Widget build(BuildContext context) {
    final testChangeNotifier = context.read<TestChangeNotifier>();

    return ListenableBuilder(
      listenable: testChangeNotifier,
      builder: (context, child) => Text(
        'Json with secret -> ${testChangeNotifier.testModel.toJson()}',
        softWrap: true,
      ),
    );
  }
}
