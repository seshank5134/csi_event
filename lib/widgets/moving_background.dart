import 'package:flutter/material.dart';
import 'dart:math';

class MovingBackground extends StatefulWidget {
  const MovingBackground({super.key});

  @override
  State<MovingBackground> createState() => _MovingBackgroundState();
}

class _MovingBackgroundState extends State<MovingBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final Random _random = Random();

  List<Color> colors = [
    Colors.purple.shade300,
    Colors.orange.shade300,
    Colors.blue.shade300,
    Colors.pink.shade200,
    Colors.green.shade200,
    Colors.yellow.shade300,
  ];

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 20))
          ..repeat();
    _animation = Tween<double>(begin: 0, end: 2 * pi).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          painter: _BackgroundPainter(_animation.value, colors),
          child: Container(),
        );
      },
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  final double progress;
  final List<Color> colors;
  _BackgroundPainter(this.progress, this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint();
    final double radius = max(size.width, size.height) * 0.6;

    for (int i = 0; i < colors.length; i++) {
      final double offsetAngle = progress + (i * pi / 3);
      final double x = size.width / 2 + radius * cos(offsetAngle) / 2;
      final double y = size.height / 2 + radius * sin(offsetAngle) / 2;

      paint.color = colors[i].withOpacity(0.3);
      canvas.drawCircle(Offset(x, y), 150, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BackgroundPainter oldDelegate) => true;
}
