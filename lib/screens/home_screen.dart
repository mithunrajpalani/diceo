import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import 'player_selection_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo/Icon
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.pepsiGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.pepsiBlue.withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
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
              const SizedBox(height: 40),
              
              // Title
              ShaderMask(
                shaderCallback: (bounds) => AppColors.pepsiGradient.createShader(bounds),
                child: Text(
                  'Diceo',
                  style: AppTextStyles.title.copyWith(
                    fontSize: 64,
                    color: Colors.white,
                  ),
                ),
              ),
              
              Text(
                'The Ultimate Dice Game',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.pepsiBlue,
                  letterSpacing: 1.2,
                ),
              ),
              
              const SizedBox(height: 80),
              
              // Action Buttons
              _buildButton(
                context,
                'START PARTY',
                AppColors.pepsiBlue,
                Colors.white,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PlayerSelectionScreen()),
                  );
                },
              ),
              
              const SizedBox(height: 20),
              
              _buildButton(
                context,
                'HOW TO PLAY',
                Colors.white,
                AppColors.pepsiBlue,
                () {
                  _showHowToPlay(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    String text,
    Color bg,
    Color textColor,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.pepsiBlue, width: 2),
          boxShadow: [
            BoxShadow(
              color: AppColors.pepsiBlue.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Text(
          text,
          style: AppTextStyles.button.copyWith(color: textColor),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  void _showHowToPlay(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'How to Play',
              style: AppTextStyles.title.copyWith(
                fontSize: 32,
                color: AppColors.pepsiBlue,
              ),
            ),
            const SizedBox(height: 20),
            const Text('1. Choose number of players (2-6).'),
            const Text('2. Roll the dice to move across the grid.'),
            const Text('3. Land on special boxes to complete thirsty tasks!'),
            const Text('4. First one to box 100 wins the Glory!'),
            const SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.pepsiBlue,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                child: const Text('GOT IT', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
