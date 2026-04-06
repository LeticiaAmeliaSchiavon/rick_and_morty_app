import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';

mixin DominantColorMixin<T extends StatefulWidget> on State<T> {
  Color cardColor = const Color(0xFF444444);

  Future<void> loadColor(String imageUrl) async {
    try {
      final generator = await PaletteGenerator.fromImageProvider(
        NetworkImage(imageUrl),
        size: const Size(100, 100),
      );
      final color =
          generator.dominantColor?.color ??
          generator.mutedColor?.color ??
          const Color(0xFF444444);
      if (mounted) setState(() => cardColor = color);
    } catch (_) {}
  }
}
