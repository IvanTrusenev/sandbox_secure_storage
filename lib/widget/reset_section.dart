import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_secure_storage/model/test_model.dart';
import 'package:sandbox_secure_storage/state/secure_change_notifier.dart';
import 'package:sandbox_secure_storage/state/test_change_notifier.dart';
import 'package:sandbox_secure_storage/storage/secure_storage.dart';
import 'package:sandbox_secure_storage/widget/debounced_filled_button.dart';

class ResetSection extends StatelessWidget {
  const ResetSection({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return DebouncedFilledButton(
      text: 'Reset',
      onPressed: () async {
        controller.clear();
        context.read<TestChangeNotifier>().testModel = TestModel();
        context.read<SecureChangeNotifier>().secret = '';
        SecureStorage.instance.deleteSecret();
      },
    );
  }
}
