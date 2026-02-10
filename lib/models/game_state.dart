import 'player.dart';
import 'task_box.dart';

enum GamePhase {
  notStarted,
  playing,
  finished,
}

class GameState {
  final List<Player> players;
  final Map<int, TaskBox> taskBoxes;
  final int currentPlayerIndex;
  final GamePhase phase;
  final int? lastDiceRoll;
  final bool isClockwise;
  final List<Player> rankings;

  GameState({
    required this.players,
    required this.taskBoxes,
    this.currentPlayerIndex = 0,
    this.phase = GamePhase.notStarted,
    this.lastDiceRoll,
    this.isClockwise = true,
    this.rankings = const [],
  });

  Player get currentPlayer => players[currentPlayerIndex];

  GameState copyWith({
    List<Player>? players,
    Map<int, TaskBox>? taskBoxes,
    int? currentPlayerIndex,
    GamePhase? phase,
    int? lastDiceRoll,
    bool? isClockwise,
    List<Player>? rankings,
    bool clearLastDiceRoll = false,
  }) {
    return GameState(
      players: players ?? this.players,
      taskBoxes: taskBoxes ?? this.taskBoxes,
      currentPlayerIndex: currentPlayerIndex ?? this.currentPlayerIndex,
      phase: phase ?? this.phase,
      lastDiceRoll: clearLastDiceRoll ? null : (lastDiceRoll ?? this.lastDiceRoll),
      isClockwise: isClockwise ?? this.isClockwise,
      rankings: rankings ?? this.rankings,
    );
  }
}
