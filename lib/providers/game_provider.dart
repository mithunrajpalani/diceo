import 'dart:math';
import 'package:flutter/material.dart';
import '../models/game_state.dart';
import '../models/player.dart';
import '../models/task_box.dart';
import '../utils/task_generator.dart';
import '../utils/sound_manager.dart';
import '../constants/app_colors.dart';

class GameProvider extends ChangeNotifier {
  GameState _gameState = GameState(
    players: [],
    taskBoxes: {},
  );

  final SoundManager _soundManager = SoundManager();
  final Random _random = Random();

  GameState get gameState => _gameState;
  bool get isMuted => _soundManager.isMuted;

  void toggleMute() {
    _soundManager.toggleMute();
    notifyListeners();
  }

  // Initialize game with number of players
  void initializeGame(int playerCount) {
    final List<Player> players = [];
    final playerColors = [
      AppColors.player1Color,
      AppColors.player2Color,
      AppColors.player3Color,
      AppColors.player4Color,
      AppColors.player5Color,
      AppColors.player6Color,
    ];
    final playerIcons = [
      Icons.rocket_launch,
      Icons.auto_awesome,
      Icons.bolt,
      Icons.star,
      Icons.favorite,
      Icons.extension,
    ];

    for (int i = 0; i < playerCount; i++) {
      players.add(Player(
        id: i,
        name: 'Player ${i + 1}',
        color: playerColors[i],
        icon: playerIcons[i],
      ));
    }

    _gameState = GameState(
      players: players,
      taskBoxes: TaskGenerator.generateTaskBoxes(),
      phase: GamePhase.playing,
    );

    notifyListeners();
  }

  // Roll dice for current player
  Future<int> rollDice() async {
    if (_gameState.phase != GamePhase.playing) return 0;

    // Play dice roll sound
    await _soundManager.playDiceRoll();

    // Generate random number 1-6
    final diceValue = 1 + _random.nextInt(6);

    _gameState = _gameState.copyWith(
      lastDiceRoll: diceValue,
    );
    notifyListeners();

    // Wait for animation
    await Future.delayed(const Duration(milliseconds: 800));

    return diceValue;
  }

  // Move current player - returns the TaskBox if one was hit
  Future<TaskBox?> movePlayer(int steps) async {
    final currentPlayer = _gameState.currentPlayer;
    final newPosition = currentPlayer.position + steps;

    // Check if move is valid (can't exceed 100)
    if (newPosition > 100) {
      // Invalid move - skip turn
      await _nextTurn();
      return null;
    }

    // Update player position
    final updatedPlayers = List<Player>.from(_gameState.players);
    final playerIndex = _gameState.currentPlayerIndex;
    updatedPlayers[playerIndex] = currentPlayer.copyWith(position: newPosition);

    _gameState = _gameState.copyWith(players: updatedPlayers);
    notifyListeners();

    // Play move sound
    await _soundManager.playMove();

    // Wait for move animation
    await Future.delayed(const Duration(milliseconds: 500));

    // Check if player won
    if (newPosition == 100) {
      return _handlePlayerFinished(updatedPlayers, playerIndex);
    }

    // Check if landed on task box
    if (_gameState.taskBoxes.containsKey(newPosition)) {
      await _soundManager.playTask();
      return _gameState.taskBoxes[newPosition];
    } else {
      // No task, move to next turn
      await _nextTurn();
      return null;
    }
  }

  Future<TaskBox?> _handlePlayerFinished(List<Player> players, int playerIndex) async {
    final finishedPlayer = players[playerIndex].copyWith(isFinished: true);
    players[playerIndex] = finishedPlayer;
    
    final newRankings = List<Player>.from(_gameState.rankings)..add(finishedPlayer);
    
    _gameState = _gameState.copyWith(
      players: players,
      rankings: newRankings,
    );
    
    await _soundManager.playWin();
    notifyListeners();

    // Check if game should end
    // Game ends if only one player is left (who hasn't finished)
    // or if it's a 1-player game (unlikely but possible in some configs)
    final activePlayers = players.where((p) => !p.isFinished).toList();
    
    if (activePlayers.isEmpty || (players.length > 1 && activePlayers.length == 1)) {
      // Game over
      // If 1 player left, they automatically get the last rank
      List<Player> finalRankings = List<Player>.from(newRankings);
      if (activePlayers.length == 1) {
        finalRankings.add(activePlayers.first);
      }
      
      _gameState = _gameState.copyWith(
        phase: GamePhase.finished,
        rankings: finalRankings,
      );
      notifyListeners();
    } else {
      // Game continues for others
      await _nextTurn();
    }
    
    return null;
  }

  // Apply task effect after popup is dismissed
  Future<void> applyTaskEffect(TaskBox task) async {
    final currentPlayer = _gameState.currentPlayer;
    final List<Player> updatedPlayers = List<Player>.from(_gameState.players);
    final playerIndex = _gameState.currentPlayerIndex;
    bool extraTurn = false;

    switch (task.type) {
      case TaskType.goBack3:
        final newPos = max(1, currentPlayer.position - 3);
        updatedPlayers[playerIndex] = currentPlayer.copyWith(position: newPos);
        break;

      case TaskType.goBack5:
        final newPos = max(1, currentPlayer.position - 5);
        updatedPlayers[playerIndex] = currentPlayer.copyWith(position: newPos);
        break;

      case TaskType.goBack10:
        final newPos = max(1, currentPlayer.position - 10);
        updatedPlayers[playerIndex] = currentPlayer.copyWith(position: newPos);
        break;

      case TaskType.moveForward3:
        final newPos = min(100, currentPlayer.position + 3);
        updatedPlayers[playerIndex] = currentPlayer.copyWith(position: newPos);
        if (newPos == 100) {
          await _handlePlayerFinished(updatedPlayers, playerIndex);
          return;
        }
        break;

      case TaskType.moveForward4:
        final newPos = min(100, currentPlayer.position + 4);
        updatedPlayers[playerIndex] = currentPlayer.copyWith(position: newPos);
        if (newPos == 100) {
          await _handlePlayerFinished(updatedPlayers, playerIndex);
          return;
        }
        break;

      case TaskType.moveForward5:
      case TaskType.moveForward6:
        final steps = task.type == TaskType.moveForward5 ? 5 : 6;
        final newPos = min(100, currentPlayer.position + steps);
        updatedPlayers[playerIndex] = currentPlayer.copyWith(position: newPos);
        if (newPos == 100) {
          await _handlePlayerFinished(updatedPlayers, playerIndex);
          return;
        }
        break;

      case TaskType.skipNext1Turn:
        updatedPlayers[playerIndex] = updatedPlayers[playerIndex].copyWith(
          skipTurns: updatedPlayers[playerIndex].skipTurns + 1,
        );
        break;

      case TaskType.skipNext2Turns:
        updatedPlayers[playerIndex] = updatedPlayers[playerIndex].copyWith(
          skipTurns: updatedPlayers[playerIndex].skipTurns + 2,
        );
        break;

      case TaskType.opponentLosesTurn:
        final nextIndex = _getNextPlayerIndex();
        updatedPlayers[nextIndex] = updatedPlayers[nextIndex].copyWith(
          skipTurns: updatedPlayers[nextIndex].skipTurns + 1,
        );
        break;

      case TaskType.extraTurn:
        extraTurn = true;
        break;

      case TaskType.reverseTurnOrder:
        _gameState = _gameState.copyWith(
          isClockwise: !_gameState.isClockwise,
        );
        break;

      case TaskType.truthOrDare:
      case TaskType.singSong:
      case TaskType.pickupLine:
      case TaskType.tellJoke:
      case TaskType.complimentPlayer:
      case TaskType.groupHuddle:
      case TaskType.shareSecret:
      case TaskType.dance:
      case TaskType.watchExchange:
      case TaskType.accentChallenge:
      case TaskType.phoneConfession:
      case TaskType.silentTurn:
      case TaskType.movieDialogue:
      case TaskType.mimicPlayer:
      case TaskType.reverseName:
      case TaskType.noThumbs:
      case TaskType.freeze:
      case TaskType.rhymeTime:
      case TaskType.slowMo:
      case TaskType.robotTalk:
      case TaskType.animalInstinct:
      case TaskType.shadowArt:
      case TaskType.emojiCharades:
      case TaskType.theBard:
      case TaskType.spreadTheLove:
      case TaskType.secretHandshake:
        // Social tasks don't have mechanical movements
        // They are for friends to play manually
        break;

      case TaskType.randomSurprise:
        final isGood = _random.nextBool();
        if (isGood) {
          final newPos = min(100, currentPlayer.position + 3);
          updatedPlayers[playerIndex] = currentPlayer.copyWith(position: newPos);
          if (newPos == 100) {
            await _handlePlayerFinished(updatedPlayers, playerIndex);
            return;
          }
        } else {
          final newPos = max(1, currentPlayer.position - 3);
          updatedPlayers[playerIndex] = currentPlayer.copyWith(position: newPos);
        }
        break;
    }

    _gameState = _gameState.copyWith(players: updatedPlayers);
    notifyListeners();

    // Move to next turn unless it's an extra turn
    if (!extraTurn) {
      await _nextTurn();
    }
  }



  // Move to next turn
  Future<void> _nextTurn() async {
    int nextIndex = _getNextPlayerIndex();
    final List<Player> updatedPlayers = List<Player>.from(_gameState.players);
    
    // We want to find the first player starting from nextIndex who has 0 skip turns.
    // Every player we "pass" who has skip turns should have one skip turn consumed.
    int startIndex = nextIndex;
    bool foundActive = false;
    
    while (!foundActive) {
      if (updatedPlayers[nextIndex].hasSkipTurn || updatedPlayers[nextIndex].isFinished) {
        if (updatedPlayers[nextIndex].hasSkipTurn && !updatedPlayers[nextIndex].isFinished) {
          // Decrement skip turn for this player
          updatedPlayers[nextIndex] = updatedPlayers[nextIndex].copyWith(
            skipTurns: updatedPlayers[nextIndex].skipTurns - 1,
          );
        }
        // Move to next player
        nextIndex = _getNextPlayerIndex(fromIndex: nextIndex);
        
        // Safety check to prevent infinite loop
        if (nextIndex == startIndex) break;
      } else {
        foundActive = true;
      }
    }

    _gameState = _gameState.copyWith(
      players: updatedPlayers,
      currentPlayerIndex: nextIndex,
      clearLastDiceRoll: true,
    );
    notifyListeners();
  }

  // Get next player index based on turn order
  int _getNextPlayerIndex({int? fromIndex}) {
    final currentIndex = fromIndex ?? _gameState.currentPlayerIndex;
    final playerCount = _gameState.players.length;
    
    if (_gameState.isClockwise) {
      return (currentIndex + 1) % playerCount;
    } else {
      return (currentIndex - 1 + playerCount) % playerCount;
    }
  }

  // Reset game
  void resetGame() {
    _gameState = GameState(
      players: [],
      taskBoxes: {},
    );
    notifyListeners();
  }

  // Restart game with same players
  void restartGame() {
    final playerCount = _gameState.players.length;
    initializeGame(playerCount);
  }
}
