import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import 'game_board_screen.dart';

class PlayerSelectionScreen extends StatelessWidget {
  const PlayerSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('New Game'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.pepsiBlue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'How many friends?',
              style: AppTextStyles.subtitle.copyWith(color: AppColors.pepsiBlue),
            ),
            const SizedBox(height: 48),
            _buildSelectionButton(context, 2, '2 PLAYERS'),
            _buildSelectionButton(context, 3, '3 PLAYERS'),
            _buildSelectionButton(context, 4, '4 PLAYERS'),
            _buildSelectionButton(context, 5, '5 PLAYERS'),
            _buildSelectionButton(context, 6, '6 PLAYERS'),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionButton(BuildContext context, int count, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: GestureDetector(
        onTap: () {
          final provider = Provider.of<GameProvider>(context, listen: false);
          provider.initializeGame(count);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const GameBoardScreen()),
          );
        },
        child: Container(
          width: 280,
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.pepsiBlue.withValues(alpha: 0.2)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person, color: AppColors.pepsiBlue),
              const SizedBox(width: 12),
              Text(
                label,
                style: AppTextStyles.button.copyWith(color: AppColors.pepsiBlue),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
