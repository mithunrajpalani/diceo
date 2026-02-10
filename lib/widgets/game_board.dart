import 'package:flutter/material.dart';
import '../models/game_state.dart';
import '../models/player.dart';
import '../utils/board_layout.dart';
import '../constants/app_colors.dart';
import 'player_token.dart';

class GameBoard extends StatelessWidget {
  final GameState gameState;

  const GameBoard({
    Key? key,
    required this.gameState,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxWidth < constraints.maxHeight
            ? constraints.maxWidth
            : constraints.maxHeight;
        final boardSize = Size(size, size);

        return Container(
          width: boardSize.width,
          height: boardSize.height,
          decoration: BoxDecoration(
            color: AppColors.backgroundColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ],
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _BoardBackgroundPainter(),
                ),
              ),
              
              ...List.generate(100, (index) {
                final boxNumber = index + 1;
                return _buildBox(boxNumber, boardSize);
              }),
              
              ...gameState.players.map((player) {
                return _buildPlayerToken(player, boardSize);
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBox(int boxNumber, Size boardSize) {
    final rect = BoardLayout.getBoxRect(boxNumber, boardSize);
    final isTaskBox = gameState.taskBoxes.containsKey(boxNumber);
    final isStart = boxNumber == 1;
    final isFinish = boxNumber == 100;

    return Positioned(
      left: rect.left,
      top: rect.top,
      width: rect.width,
      height: rect.height,
      child: Container(
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: isTaskBox ? AppColors.taskBoxBackground : AppColors.boxBackground,
          border: Border.all(color: AppColors.boxBorder, width: 0.5),
          boxShadow: [
            if (isTaskBox)
              BoxShadow(
                color: AppColors.pepsiBlue.withValues(alpha: 0.1),
                blurRadius: 2,
              )
          ],
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                '$boxNumber',
                style: TextStyle(
                  fontSize: rect.width * 0.35,
                  fontWeight: isStart || isFinish ? FontWeight.bold : FontWeight.normal,
                  color: isStart ? Colors.green : (isFinish ? Colors.orange : Colors.black45),
                ),
              ),
            ),
            if (isTaskBox)
              Positioned(
                top: 2,
                right: 2,
                child: Text(
                  gameState.taskBoxes[boxNumber]!.icon,
                  style: TextStyle(fontSize: rect.width * 0.25),
                ),
              ),
            if (isStart || isFinish)
              Positioned(
                bottom: 2,
                left: 0,
                right: 0,
                child: Text(
                  isStart ? 'START' : 'GLORY',
                  style: TextStyle(
                    fontSize: rect.width * 0.15,
                    fontWeight: FontWeight.bold,
                    color: isStart ? Colors.green : Colors.orange,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerToken(Player player, Size boardSize) {
    final position = BoardLayout.getBoxPosition(player.position, boardSize);
    final boxSize = BoardLayout.getBoxSize(boardSize);
    
    final playersOnSameBox = gameState.players
        .where((p) => p.position == player.position)
        .toList();
    final playerIndexOnBox = playersOnSameBox.indexOf(player);
    
    double offsetX = 0;
    double offsetY = 0;
    
    if (playersOnSameBox.length > 1) {
      final angle = (2 * 3.14159 / playersOnSameBox.length) * playerIndexOnBox;
      final radius = boxSize.width * 0.2;
      offsetX = radius * (angle == 0 ? 0 : (angle < 3.14159 ? 1 : -1).toDouble());
      offsetY = radius * (angle < 1.57 || angle > 4.71 ? -1 : 1).toDouble();
    }

    final tokenSize = boxSize.width * 0.6;

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      left: position.dx - tokenSize / 2 + offsetX,
      top: position.dy - tokenSize / 2 + offsetY,
      child: PlayerToken(
        player: player,
        size: tokenSize,
      ),
    );
  }
}

class _BoardBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.notebookLine.withValues(alpha: 0.5)
      ..strokeWidth = 1.0;

    // Draw grid lines
    const double gridSize = 25.0;
    for (double i = 0; i < size.width; i += gridSize) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += gridSize) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }

    // Doodles
    final doodlePaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    _drawChatBubble(canvas, doodlePaint, const Offset(50, 50), 25);
    _drawPencil(canvas, doodlePaint, Offset(size.width - 70, size.height - 70), 50);
    _drawCoffeeCup(canvas, doodlePaint, Offset(50, size.height - 70), 35);
    _drawBook(canvas, doodlePaint, Offset(size.width - 70, 50), 35);
  }

  void _drawChatBubble(Canvas canvas, Paint paint, Offset center, double size) {
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
          Rect.fromCenter(center: center, width: size * 2, height: size * 1.5),
          const Radius.circular(8)))
      ..moveTo(center.dx - size / 2, center.dy + size * 0.75)
      ..lineTo(center.dx - size, center.dy + size * 1.1)
      ..lineTo(center.dx - size * 0.2, center.dy + size * 0.75);
    canvas.drawPath(path, paint);
  }

  void _drawPencil(Canvas canvas, Paint paint, Offset position, double length) {
    canvas.save();
    canvas.translate(position.dx, position.dy);
    canvas.rotate(-0.5);
    canvas.drawRect(Rect.fromLTWH(0, 0, length, 12), paint);
    final tipPath = Path()
      ..moveTo(length, 0)
      ..lineTo(length + 12, 6)
      ..lineTo(length, 12)
      ..close();
    canvas.drawPath(tipPath, paint);
    canvas.restore();
  }

  void _drawCoffeeCup(Canvas canvas, Paint paint, Offset position, double size) {
    canvas.drawPath(Path()
      ..moveTo(position.dx, position.dy)
      ..lineTo(position.dx + size, position.dy)
      ..lineTo(position.dx + size * 0.8, position.dy + size)
      ..lineTo(position.dx + size * 0.2, position.dy + size)
      ..close(), paint);
    canvas.drawArc(Rect.fromCenter(center: Offset(position.dx + size, position.dy + size * 0.5), width: size * 0.5, height: size * 0.5), -1.57, 3.14, false, paint);
  }

  void _drawBook(Canvas canvas, Paint paint, Offset center, double size) {
    canvas.drawRect(Rect.fromCenter(center: center, width: size * 1.2, height: size * 1.5), paint);
    canvas.drawLine(Offset(center.dx - size * 0.4, center.dy - size * 0.5), Offset(center.dx - size * 0.4, center.dy + size * 0.5), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
