import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_secure_storage/state/secure_change_notifier.dart';
import 'package:sandbox_secure_storage/storage/secure_storage.dart';
import 'package:sandbox_secure_storage/widget/debounced_filled_button.dart';
import 'package:sandbox_secure_storage/widget/secret_json_text.dart';

class ReadSecretSection extends StatelessWidget {
  const ReadSecretSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        DebouncedFilledButton(
          text: 'Read secret',
          onPressed: () async {
            final secret = await SecureStorage.instance.readSecret();

            if (context.mounted) {
              context.read<SecureChangeNotifier>().secret = secret ?? '';
            }
          },
        ),
        SizedBox(height: 16),
        SecretJsonText(),
      ],
    );
  }
}
