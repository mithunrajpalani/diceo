import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../models/game_state.dart';
import '../widgets/game_board.dart';
import '../widgets/dice_widget.dart';
import '../widgets/task_popup.dart';
import 'win_screen.dart';
import 'home_screen.dart';

class GameBoardScreen extends StatefulWidget {
  const GameBoardScreen({Key? key}) : super(key: key);

  @override
  State<GameBoardScreen> createState() => _GameBoardScreenState();
}

class _GameBoardScreenState extends State<GameBoardScreen> {
  bool _isRolling = false;

  Future<void> _handleDiceRoll(GameProvider provider) async {
    if (_isRolling) return;
    
    setState(() => _isRolling = true);
    
    final diceValue = await provider.rollDice();
    
    // Move player and check for task
    final task = await provider.movePlayer(diceValue);
    
    if (task != null && mounted) {
      await TaskPopup.show(
        context,
        task,
        () {
          Navigator.pop(context);
          provider.applyTaskEffect(task);
        },
      );
    }
    
    // Check if game finished
    if (provider.gameState.phase == GamePhase.finished && mounted) {
      await Future.delayed(const Duration(milliseconds: 500));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => WinScreen(
            rankings: provider.gameState.rankings,
          ),
        ),
      );
    }
    
    setState(() => _isRolling = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Consumer<GameProvider>(
          builder: (context, provider, child) {
            final gameState = provider.gameState;
            final currentPlayer = gameState.currentPlayer;
            final playerCount = gameState.players.length;

            return Stack(
              children: [
                Column(
                  children: [
                    // Top bar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Back Button
                          IconButton(
                            icon: const Icon(Icons.arrow_back_ios, color: AppColors.pepsiBlue),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('End Game?'),
                                  content: const Text('Are you sure you want to end the current game and return to home?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context); // Close dialog
                                        provider.resetGame();
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(builder: (context) => const HomeScreen()),
                                        );
                                      },
                                      child: const Text('Exit', style: TextStyle(color: Colors.red)),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          
                          // Current player info
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 5,
                                )
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 14,
                                  height: 14,
                                  decoration: BoxDecoration(
                                    color: currentPlayer.color,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Diceo - ${currentPlayer.name}',
                                  style: AppTextStyles.playerName.copyWith(
                                    fontSize: 16,
                                    color: AppColors.pepsiBlue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          // Sound toggle
                          IconButton(
                            icon: Icon(
                              provider.isMuted ? Icons.volume_off : Icons.volume_up,
                              color: AppColors.pepsiBlue,
                            ),
                            onPressed: provider.toggleMute,
                          ),
                        ],
                      ),
                    ),
                    
                    // Game board
                    Expanded(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: GameBoard(gameState: gameState),
                        ),
                      ),
                    ),
                    
                    // Empty space for dice at corners (if needed) or padding
                    const SizedBox(height: 80),
                  ],
                ),
                
                // Dice at corners/edges
                ..._buildCornerDice(gameState, provider, playerCount),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _buildCornerDice(GameState gameState, GameProvider provider, int playerCount) {
    if (playerCount == 2) {
      return [
        Positioned(top: 80, left: 16, child: _buildPlayerDice(gameState.players[0], provider, 0, gameState)),
        Positioned(bottom: 16, right: 16, child: _buildPlayerDice(gameState.players[1], provider, 1, gameState)),
      ];
    } else if (playerCount == 3) {
      return [
        Positioned(top: 80, left: 16, child: _buildPlayerDice(gameState.players[0], provider, 0, gameState)),
        Positioned(top: 80, right: 16, child: _buildPlayerDice(gameState.players[1], provider, 1, gameState)),
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: _buildPlayerDice(gameState.players[2], provider, 2, gameState),
          ),
        ),
      ];
    } else if (playerCount == 4) {
      return [
        Positioned(top: 80, left: 16, child: _buildPlayerDice(gameState.players[0], provider, 0, gameState)),
        Positioned(top: 80, right: 16, child: _buildPlayerDice(gameState.players[1], provider, 1, gameState)),
        Positioned(bottom: 16, left: 16, child: _buildPlayerDice(gameState.players[2], provider, 2, gameState)),
        Positioned(bottom: 16, right: 16, child: _buildPlayerDice(gameState.players[3], provider, 3, gameState)),
      ];
    } else if (playerCount == 5) {
      return [
        Positioned(top: 80, left: 16, child: _buildPlayerDice(gameState.players[0], provider, 0, gameState)),
        Positioned(top: 80, right: 16, child: _buildPlayerDice(gameState.players[1], provider, 1, gameState)),
        Positioned(bottom: 16, left: 16, child: _buildPlayerDice(gameState.players[2], provider, 2, gameState)),
        Positioned(bottom: 16, right: 16, child: _buildPlayerDice(gameState.players[3], provider, 3, gameState)),
        Positioned(
          bottom: 16,
          left: 0,
          right: 0,
          child: Center(child: _buildPlayerDice(gameState.players[4], provider, 4, gameState)),
        ),
      ];
    } else {
      // 6 players
      return [
        Positioned(top: 80, left: 16, child: _buildPlayerDice(gameState.players[0], provider, 0, gameState)),
        Positioned(top: 80, right: 16, child: _buildPlayerDice(gameState.players[1], provider, 1, gameState)),
        Positioned(
          top: 80,
          left: 0,
          right: 0,
          child: Center(child: _buildPlayerDice(gameState.players[2], provider, 2, gameState)),
        ),
        Positioned(bottom: 16, left: 16, child: _buildPlayerDice(gameState.players[3], provider, 3, gameState)),
        Positioned(bottom: 16, right: 16, child: _buildPlayerDice(gameState.players[4], provider, 4, gameState)),
        Positioned(
          bottom: 16,
          left: 0,
          right: 0,
          child: Center(child: _buildPlayerDice(gameState.players[5], provider, 5, gameState)),
        ),
      ];
    }
  }

  Widget _buildPlayerDice(
    dynamic player,
    GameProvider provider,
    int playerIndex,
    GameState gameState,
  ) {
    final isCurrentPlayer = gameState.currentPlayerIndex == playerIndex;
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          player.name,
          style: AppTextStyles.gameInfo.copyWith(
            fontWeight: isCurrentPlayer ? FontWeight.bold : FontWeight.normal,
            color: isCurrentPlayer ? player.color : Colors.grey,
          ),
        ),
        const SizedBox(height: 8),
        DiceWidget(
          value: isCurrentPlayer ? gameState.lastDiceRoll : null,
          isActive: isCurrentPlayer && !_isRolling,
          onTap: isCurrentPlayer && !_isRolling
              ? () => _handleDiceRoll(provider)
              : null,
          color: Colors.white,
        ),
      ],
    );
  }
}
