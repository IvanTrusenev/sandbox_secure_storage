import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_secure_storage/model/test_model.dart';
import 'package:sandbox_secure_storage/state/test_change_notifier.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Secret',
      ),
      onChanged: (value) => context.read<TestChangeNotifier>().testModel =
          TestModel(secret: value),
    );
  }
}
