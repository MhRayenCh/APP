import 'package:flutter/material.dart';
import 'package:myapp/core/constante/donnees_exemple.dart';
import 'package:myapp/core/utiles/outils_interface.dart';

/// Écran qui affiche le détail d'un conseil santé (titre, contenu, rappel).
class EcranDetailConseil extends StatelessWidget {
  const EcranDetailConseil({super.key, required this.conseil});
  final HealthTip conseil;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 240,
            backgroundColor: scheme.surface,
            title: Text(conseil.title),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  ImageReseau(url: conseil.imageUrl, borderRadius: BorderRadius.zero),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.30),
                            Colors.black.withValues(alpha: 0.70),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: OutilsInterface.verre(
                      context: context,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            conseil.subtitle,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            conseil.note,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("À appliquer aujourd'hui", style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 10),
                  ...conseil.bullets.map(
                    (b) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_rounded, size: 20, color: scheme.primary),
                          const SizedBox(width: 10),
                          Expanded(child: Text(b)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Ajouté aux favoris (exemple)')),
                      );
                    },
                    icon: const Icon(Icons.favorite_rounded),
                    label: const Text('Ajouter aux favoris'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
