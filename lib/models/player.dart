import 'package:flutter/material.dart';

class Player {
  final int id;
  final String name;
  final Color color;
  final IconData icon;
  final int position;
  final int skipTurns;
  final bool isFinished;

  Player({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
    this.position = 1,
    this.skipTurns = 0,
    this.isFinished = false,
  });

  bool get hasSkipTurn => skipTurns > 0;

  Player copyWith({
    int? position,
    int? skipTurns,
    bool? isFinished,
  }) {
    return Player(
      id: id,
      name: name,
      color: color,
      icon: icon,
      position: position ?? this.position,
      skipTurns: skipTurns ?? this.skipTurns,
      isFinished: isFinished ?? this.isFinished,
    );
  }
}
