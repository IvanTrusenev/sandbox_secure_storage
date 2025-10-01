import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_secure_storage/state/secure_change_notifier.dart';
import 'package:sandbox_secure_storage/state/test_change_notifier.dart';
import 'package:sandbox_secure_storage/storage/secure_storage.dart';
import 'package:sandbox_secure_storage/widget/debounced_filled_button.dart';

class WriteSecretSection extends StatelessWidget {
  const WriteSecretSection({super.key});

  @override
  Widget build(BuildContext context) {
    return DebouncedFilledButton(
      text: 'Write secret',
      onPressed: () async {
        final testModel = context.read<TestChangeNotifier>().testModel;
        final testModelAsStr = testModel.toJson().toString();

        SecureStorage.instance.writeSecret(testModelAsStr);
      },
    );
  }
}
