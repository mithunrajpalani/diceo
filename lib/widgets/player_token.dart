import 'package:flutter/material.dart';
import '../models/player.dart';

class PlayerToken extends StatelessWidget {
  final Player player;
  final double size;

  const PlayerToken({
    Key? key,
    required this.player,
    required this.size,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: player.color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: player.color.withValues(alpha: 0.5),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Icon(
        player.icon,
        color: Colors.white,
        size: size * 0.6,
      ),
    );
  }
}
