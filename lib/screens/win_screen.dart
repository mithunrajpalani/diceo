import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/player.dart';
import '../constants/app_text_styles.dart';
import '../providers/game_provider.dart';
import '../constants/app_colors.dart';
import 'home_screen.dart';
import 'game_board_screen.dart';

class WinScreen extends StatelessWidget {
  final List<Player> rankings;

  const WinScreen({
    Key? key,
    required this.rankings,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final winner = rankings.first;
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [winner.color, winner.color.withValues(alpha: 0.6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/app_icon.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Diceo Standings',
                  style: AppTextStyles.winText.copyWith(
                    fontSize: 32,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        offset: const Offset(2, 4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 20,
                        )
                      ],
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: rankings.length,
                      separatorBuilder: (context, index) => const Divider(),
                      itemBuilder: (context, index) {
                        final player = rankings[index];
                        final position = index + 1;
                        
                        String positionText;
                        Color positionColor;
                        
                        switch (position) {
                          case 1:
                            positionText = '1ST - CHAMPION';
                            positionColor = Colors.amber.shade700;
                            break;
                          case 2:
                            positionText = '2ND PLACE';
                            positionColor = Colors.grey.shade600;
                            break;
                          case 3:
                            positionText = '3RD PLACE';
                            positionColor = Colors.brown.shade600;
                            break;
                          default:
                            positionText = '$position PLACE';
                            positionColor = Colors.black54;
                        }
                        
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: player.color,
                                child: Icon(player.icon, color: Colors.white),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      player.name,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    Text(
                                      positionText,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: positionColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (position == 1)
                                const Text('👑', style: TextStyle(fontSize: 24)),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                _buildButton(
                  context,
                  'START NEW SERIES',
                  Colors.white,
                  AppColors.pepsiBlue,
                  () {
                    final provider = Provider.of<GameProvider>(context, listen: false);
                    provider.restartGame();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const GameBoardScreen()),
                    );
                  },
                ),
                const SizedBox(height: 16),
                _buildButton(
                  context,
                  'BACK TO LOBBY',
                  Colors.white.withValues(alpha: 0.7),
                  AppColors.pepsiBlue,
                  () {
                    final provider = Provider.of<GameProvider>(context, listen: false);
                    provider.resetGame();
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                      (route) => false,
                    );
                  },
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    String text,
    Color color,
    Color textColor,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          text,
          style: AppTextStyles.button.copyWith(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
