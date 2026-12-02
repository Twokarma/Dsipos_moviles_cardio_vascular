import 'package:flutter/material.dart';

/// Efecto "shimmer": un brillo que recorre a sus hijos (cajas blancas).
class Shimmer extends StatefulWidget {
  final Widget child;
  const Shimmer({super.key, required this.child});

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))
        ..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (_, child) => ShaderMask(
        blendMode: BlendMode.srcATop,
        shaderCallback: (bounds) => LinearGradient(
          begin: Alignment(-1.5 + 3 * _c.value, -0.3),
          end: Alignment(-0.5 + 3 * _c.value, 0.3),
          colors: const [Color(0xFFE3E7EC), Color(0xFFF6F8FA), Color(0xFFE3E7EC)],
          stops: const [0.1, 0.5, 0.9],
        ).createShader(bounds),
        child: child,
      ),
    );
  }
}

/// Caja gris de relleno. Debe ir dentro de un [Shimmer].
class SkeletonBox extends StatelessWidget {
  final double? width;
  final double height;
  final double radius;
  const SkeletonBox({super.key, this.width, this.height = 16, this.radius = 8});

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(radius)),
      );
}

/// Una fila de lista falsa: círculo + dos líneas.
class SkeletonFila extends StatelessWidget {
  const SkeletonFila({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Row(children: [
          SkeletonBox(width: 44, height: 44, radius: 22),
          SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SkeletonBox(height: 14),
              SizedBox(height: 8),
              SkeletonBox(width: 120, height: 12),
            ]),
          ),
        ]),
      );
}

class SkeletonLista extends StatelessWidget {
  final int items;
  const SkeletonLista({super.key, this.items = 5});

  @override
  Widget build(BuildContext context) => Shimmer(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(children: [for (var i = 0; i < items; i++) const SkeletonFila()]),
        ),
      );
}

class SkeletonTarjeta extends StatelessWidget {
  final double height;
  const SkeletonTarjeta({super.key, this.height = 200});

  @override
  Widget build(BuildContext context) => Shimmer(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: SkeletonBox(height: height, radius: 16),
        ),
      );
}

/// Pantalla completa de carga (transición entre pantallas).
class PantallaSkeleton extends StatelessWidget {
  const PantallaSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Shimmer(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SkeletonBox(width: 180, height: 24),
              const SizedBox(height: 24),
              const Row(children: [
                Expanded(child: SkeletonBox(height: 84, radius: 16)),
                SizedBox(width: 12),
                Expanded(child: SkeletonBox(height: 84, radius: 16)),
                SizedBox(width: 12),
                Expanded(child: SkeletonBox(height: 84, radius: 16)),
              ]),
              const SizedBox(height: 28),
              for (var i = 0; i < 5; i++) const SkeletonFila(),
            ]),
          ),
        ),
      ),
    );
  }
}
