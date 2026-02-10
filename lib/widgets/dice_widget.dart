import 'package:flutter/material.dart';
import 'dart:math' as math;

class DiceWidget extends StatefulWidget {
  final int? value;
  final bool isActive;
  final VoidCallback? onTap;
  final Color color;

  const DiceWidget({
    Key? key,
    this.value,
    required this.isActive,
    this.onTap,
    this.color = Colors.white,
  }) : super(key: key);

  @override
  State<DiceWidget> createState() => _DiceWidgetState();
}

class _DiceWidgetState extends State<DiceWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  bool _isRolling = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _rotationAnimation = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _roll() {
    if (!widget.isActive || _isRolling) return;
    
    setState(() => _isRolling = true);
    _controller.forward(from: 0).then((_) {
      setState(() => _isRolling = false);
    });
    
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _roll,
      child: AnimatedBuilder(
        animation: _rotationAnimation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _isRolling ? _rotationAnimation.value : 0,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: widget.color,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: widget.isActive ? Colors.yellow : Colors.grey,
                  width: widget.isActive ? 3 : 1,
                ),
                boxShadow: widget.isActive
                    ? [
                        BoxShadow(
                          color: Colors.yellow.withOpacity(0.5),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ]
                    : [],
              ),
              child: CustomPaint(
                painter: _DicePainter(value: widget.value ?? 1),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DicePainter extends CustomPainter {
  final int value;

  _DicePainter({required this.value});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final dotRadius = size.width * 0.08;
    final center = Offset(size.width / 2, size.height / 2);
    final quarterX = size.width / 4;
    final quarterY = size.height / 4;

    void drawDot(Offset offset) {
      canvas.drawCircle(offset, dotRadius, paint);
    }

    switch (value) {
      case 1:
        drawDot(center);
        break;
      case 2:
        drawDot(Offset(quarterX, quarterY));
        drawDot(Offset(size.width - quarterX, size.height - quarterY));
        break;
      case 3:
        drawDot(Offset(quarterX, quarterY));
        drawDot(center);
        drawDot(Offset(size.width - quarterX, size.height - quarterY));
        break;
      case 4:
        drawDot(Offset(quarterX, quarterY));
        drawDot(Offset(size.width - quarterX, quarterY));
        drawDot(Offset(quarterX, size.height - quarterY));
        drawDot(Offset(size.width - quarterX, size.height - quarterY));
        break;
      case 5:
        drawDot(Offset(quarterX, quarterY));
        drawDot(Offset(size.width - quarterX, quarterY));
        drawDot(center);
        drawDot(Offset(quarterX, size.height - quarterY));
        drawDot(Offset(size.width - quarterX, size.height - quarterY));
        break;
      case 6:
        drawDot(Offset(quarterX, quarterY));
        drawDot(Offset(size.width - quarterX, quarterY));
        drawDot(Offset(quarterX, center.dy));
        drawDot(Offset(size.width - quarterX, center.dy));
        drawDot(Offset(quarterX, size.height - quarterY));
        drawDot(Offset(size.width - quarterX, size.height - quarterY));
        break;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
