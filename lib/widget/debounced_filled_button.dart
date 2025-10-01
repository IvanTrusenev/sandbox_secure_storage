import 'package:flutter/material.dart';
import 'dart:async';

class DebouncedFilledButton extends StatefulWidget {
  const DebouncedFilledButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.duration = const Duration(milliseconds: 500),
  });

  final String text;
  final VoidCallback onPressed;
  final Duration duration;

  @override
  State<DebouncedFilledButton> createState() => _DebouncedFilledButtonState();
}

class _DebouncedFilledButtonState extends State<DebouncedFilledButton> {
  Timer? _debounce;
  bool _isEnabled = true;

  void _onButtonPressed() {
    if (!_isEnabled) {
      return;
    }

    setState(() => _isEnabled = false);

    widget.onPressed();

    _debounce = Timer(widget.duration, () {
      if (mounted) {
        setState(() => _isEnabled = true);
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: _isEnabled ? _onButtonPressed : null,
      child: Text(widget.text),
    );
  }
}
