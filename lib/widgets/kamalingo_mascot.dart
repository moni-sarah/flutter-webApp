import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Kamalingo Lion Mascot Widget
/// Displays the Kamalingo lion mascot SVG with customizable size
class KamalingoMascot extends StatelessWidget {
  final double size;
  final Color? color;

  const KamalingoMascot({
    super.key,
    this.size = 64,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/kamalingo-lion.svg',
      width: size,
      height: size,
      colorFilter: color != null
          ? ColorFilter.mode(color!, BlendMode.srcIn)
          : null,
    );
  }
}

/// Large mascot for empty states and welcome screens
class KamalingoMascotLarge extends StatelessWidget {
  const KamalingoMascotLarge({super.key});

  @override
  Widget build(BuildContext context) {
    return const KamalingoMascot(size: 128);
  }
}

/// Medium mascot for help dialogs and tips
class KamalingoMascotMedium extends StatelessWidget {
  const KamalingoMascotMedium({super.key});

  @override
  Widget build(BuildContext context) {
    return const KamalingoMascot(size: 80);
  }
}

/// Small mascot for inline use
class KamalingoMascotSmall extends StatelessWidget {
  const KamalingoMascotSmall({super.key});

  @override
  Widget build(BuildContext context) {
    return const KamalingoMascot(size: 48);
  }
}

