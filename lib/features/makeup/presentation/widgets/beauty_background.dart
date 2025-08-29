import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/app_theme.dart';

/// Fondo con blobs **responsivos**: los tamaños se calculan con base
/// al lado más corto de la pantalla, evitando deformaciones en móvil.
class BeautyBackground extends StatelessWidget {
  final Widget child;
  const BeautyBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final minSide = min(constraints.maxWidth, constraints.maxHeight).clamp(280.0, 2000.0);

        return Stack(children: [
          // Degradé base
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.petal, AppTheme.cream],
                begin: Alignment.topLeft, end: Alignment.bottomRight),
            ),
          ),
          // Blobs con tamaño relativo
          _Blob(
            alignment: const Alignment(-0.95, -0.95),      // esquina sup-izq
            size: minSide * 0.42,
            color: AppTheme.blush.withOpacity(.35),
            dy: 8,
          ),
          _Blob(
            alignment: const Alignment(0.95, 0.95),         // esquina inf-der
            size: minSide * 0.50,
            color: AppTheme.rose.withOpacity(.22),
            dy: -10,
          ),
          _Blob(
            alignment: const Alignment(0.95, -0.2),         // lado derecho
            size: minSide * 0.30,
            color: AppTheme.plum.withOpacity(.10),
            dy: 6,
          ),
          // Contenido
          child,
        ]);
      },
    );
  }
}

class _Blob extends StatelessWidget {
  final Alignment alignment;
  final double size;
  final Color color;
  final double dy; // desplazamiento vertical animado

  const _Blob({
    required this.alignment,
    required this.size,
    required this.color,
    this.dy = 8,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final blob = Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size), // círculo perfecto
        boxShadow: [BoxShadow(color: color.withOpacity(.25), blurRadius: 24, spreadRadius: 4)],
      ),
    )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .moveY(duration: 2200.ms, begin: 0, end: dy, curve: Curves.easeInOut)
        .fadeIn(duration: 800.ms);

    return Align(alignment: alignment, child: RepaintBoundary(child: blob));
  }
}
