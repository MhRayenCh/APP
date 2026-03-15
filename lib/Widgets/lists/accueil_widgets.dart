import 'package:flutter/material.dart';
import 'package:myapp/core/constante/donnees_exemple.dart';
import 'package:myapp/core/utiles/outils_interface.dart';

/// Barre de recherche de l'accueil (spécialité, médecin, clinique).
class SearchBarAccueil extends StatelessWidget {
  const SearchBarAccueil({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      onSubmitted: (value) {
        onChanged(value);
        FocusScope.of(context).unfocus();
      },
      decoration: InputDecoration(
        hintText: 'Rechercher spécialité, médecin, clinique…',
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: controller.text.trim().isEmpty
            ? Icon(Icons.tune_rounded, color: scheme.onSurfaceVariant)
            : IconButton(
                onPressed: onClear,
                icon: const Icon(Icons.close_rounded),
                tooltip: 'Effacer',
              ),
        filled: true,
        fillColor: scheme.surface,
        border: OutlineInputBorder(borderRadius: OutilsInterface.radius20, borderSide: BorderSide.none),
      ),
    );
  }
}

/// Tuiles "Prendre RDV" et "Urgence".
class QuickActionsAccueil extends StatelessWidget {
  const QuickActionsAccueil({super.key, required this.onBook, required this.onUrgence});
  final VoidCallback onBook;
  final VoidCallback onUrgence;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: ActionTileAccueil(
            icon: Icons.event_available_rounded,
            title: 'Prendre RDV',
            subtitle: 'Choisir médecin et horaire',
            color: scheme.primaryContainer,
            onTap: onBook,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ActionTileAccueil(
            icon: Icons.medical_services_rounded,
            title: 'Urgence',
            subtitle: 'Conseils rapides',
            color: scheme.secondaryContainer,
            onTap: onUrgence,
          ),
        ),
      ],
    );
  }
}

class ActionTileAccueil extends StatelessWidget {
  const ActionTileAccueil({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: OutilsInterface.radius24,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: OutilsInterface.radius24,
          boxShadow: OutilsInterface.ombreDouce(scheme),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: scheme.surface.withValues(alpha: 0.6),
                borderRadius: OutilsInterface.radius16,
              ),
              child: Icon(icon),
            ),
            const SizedBox(height: 10),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Carte médecin (liste horizontale accueil).
class DoctorCardAccueil extends StatelessWidget {
  const DoctorCardAccueil({super.key, required this.doctor, required this.onTap});
  final Doctor doctor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: OutilsInterface.radius24,
      child: SizedBox(
        width: 180,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: OutilsInterface.radius24,
            border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
            boxShadow: OutilsInterface.ombreDouce(scheme),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 110,
                  width: double.infinity,
                  child: ImageReseau(url: doctor.photoUrl, borderRadius: OutilsInterface.radius20),
                ),
                const SizedBox(height: 10),
                Text(
                  doctor.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(doctor.specialty, style: Theme.of(context).textTheme.bodySmall),
                const Spacer(),
                Row(
                  children: [
                    Icon(Icons.star_rounded, size: 18, color: scheme.tertiary),
                    const SizedBox(width: 4),
                    Text('${doctor.rating}', style: Theme.of(context).textTheme.bodyMedium),
                    const Spacer(),
                    Text('${doctor.distanceKm} km', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Carte catégorie (accueil horizontal + écran catégories grille).
/// [width] null = prend toute la place (grille), 170 = bandeau horizontal.
class CategoryCardAccueil extends StatelessWidget {
  const CategoryCardAccueil({
    super.key,
    required this.category,
    required this.onTap,
    this.width,
  });
  final Category category;
  final VoidCallback onTap;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: OutilsInterface.radius24,
      child: SizedBox(
        width: width,
        height: width != null ? null : double.infinity,
        child: ClipRRect(
          borderRadius: OutilsInterface.radius24,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ImageReseau(url: category.imageUrl, borderRadius: BorderRadius.zero),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                      colors: [
                        Colors.black.withValues(alpha: 0.65),
                        Colors.black.withValues(alpha: 0.05),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: scheme.surface.withValues(alpha: 0.90),
                      child: Icon(category.icon, color: scheme.primary),
                    ),
                    const Spacer(),
                    Text(
                      category.label,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Voir les médecins',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Carte conseil santé (accueil).
class TipCardAccueil extends StatelessWidget {
  const TipCardAccueil({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.onOpen,
  });

  final String title;
  final String subtitle;
  final String imageUrl;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: OutilsInterface.radius24,
      child: Stack(
        children: [
          SizedBox(height: 120, width: double.infinity, child: ImageReseau(url: imageUrl)),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.black.withValues(alpha: 0.50),
                    Colors.black.withValues(alpha: 0.10),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.9)),
                ),
                const SizedBox(height: 10),
                FilledButton.tonal(
                  onPressed: onOpen,
                  style: FilledButton.styleFrom(backgroundColor: scheme.surface.withValues(alpha: 0.9)),
                  child: const Text('Ouvrir'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Ligne icône + texte (RDV, lieu, etc.).
class MetaRowAccueil extends StatelessWidget {
  const MetaRowAccueil({super.key, required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 18, color: scheme.onSurfaceVariant),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}

String formatAppointmentDateTime(DateTime dt) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(dt.day)}/${two(dt.month)} • ${two(dt.hour)}:${two(dt.minute)}';
}
