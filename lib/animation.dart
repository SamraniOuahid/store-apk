import 'package:flutter/material.dart';

class FadeInAnimation extends StatefulWidget {
  final Widget child;
  final int delay;

  const FadeInAnimation({super.key, required this.child, required this.delay});

  @override
  State<FadeInAnimation> createState() => _FadeInAnimationState();
}

class _FadeInAnimationState extends State<FadeInAnimation> {
  bool isVisible = false;

  @override
  void initState() {
    super.initState();
    // On attend le délai calculé (index * 100ms) avant de rendre visible
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) {
        setState(() {
          isVisible = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isVisible ? 1.0 : 0.0, // 0 = invisible, 1 = visible
      duration: const Duration(milliseconds: 500), // Durée du fondu
      curve: Curves.easeOut,
      // On ajoute aussi un petit mouvement vers le haut
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, isVisible ? 0 : 50, 0),
        child: widget.child,
      ),
    );
  }
}