import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_secure_storage/state/secure_change_notifier.dart';

class SecretJsonText extends StatelessWidget {
  const SecretJsonText({super.key});

  @override
  Widget build(BuildContext context) {
    final secretChangeNotifier = context.read<SecureChangeNotifier>();

    return ListenableBuilder(
      listenable: secretChangeNotifier,
      builder: (context, child) => Text(
        'Json from secret -> ${secretChangeNotifier.secret}',
        softWrap: true,
      ),
    );
  }
}
