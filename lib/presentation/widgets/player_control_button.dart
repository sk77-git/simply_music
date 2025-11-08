import 'package:flutter/material.dart';

class PlayerControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const PlayerControlButton({super.key, required this.icon, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon),
      iconSize: 28,
      onPressed: onPressed,
    );
  }
}
