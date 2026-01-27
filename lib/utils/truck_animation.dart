import 'package:flutter/material.dart';

class TruckAnimation extends StatefulWidget {
  const TruckAnimation({super.key});

  @override
  State<TruckAnimation> createState() => _TruckAnimationState();
}

class _TruckAnimationState extends State<TruckAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: false); // Animación infinita hacia la derecha

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(1.5, 0),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

 @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _offsetAnimation,
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()..rotateY(3.1416), // 🔁 Giro horizontal (180°)
        child: const Text(
          '🚛',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
