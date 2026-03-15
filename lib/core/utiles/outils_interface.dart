import 'dart:ui';

import 'package:flutter/material.dart';

/// Outils d'interface communs : rayons, ombre, effet verre, image réseau.
class OutilsInterface {
  OutilsInterface._();

  static const radius16 = BorderRadius.all(Radius.circular(16));
  static const radius20 = BorderRadius.all(Radius.circular(20));
  static const radius24 = BorderRadius.all(Radius.circular(24));

  static List<BoxShadow> ombreDouce(ColorScheme scheme) => [
        BoxShadow(
          color: scheme.shadow.withValues(alpha: 0.08),
          blurRadius: 24,
          offset: const Offset(0, 12),
        ),
      ];

  /// Effet verre dépoli (blur + fond semi-transparent).
  static Widget verre({
    required BuildContext context,
    required Widget child,
    EdgeInsets padding = const EdgeInsets.all(16),
    BorderRadius borderRadius = radius24,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: scheme.surface.withValues(alpha: 0.80),
            borderRadius: borderRadius,
            border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
            boxShadow: ombreDouce(scheme),
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Image chargée depuis une URL (avec chargement et erreur).
class ImageReseau extends StatelessWidget {
  const ImageReseau({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.borderRadius = OutilsInterface.radius24,
  });

  final String url;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        url,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  scheme.primaryContainer,
                  scheme.secondaryContainer,
                ],
              ),
            ),
            child: Center(
              child: Icon(Icons.image_not_supported_rounded, color: scheme.onPrimaryContainer),
            ),
          );
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          final expected = loadingProgress.expectedTotalBytes;
          final loaded = loadingProgress.cumulativeBytesLoaded;
          final value = (expected == null) ? null : loaded / expected;
          return DecoratedBox(
            decoration: BoxDecoration(color: scheme.surfaceContainerHighest),
            child: Center(
              child: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2.5, value: value),
              ),
            ),
          );
        },
      ),
    );
  }
}

