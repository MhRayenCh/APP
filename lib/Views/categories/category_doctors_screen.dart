import 'package:flutter/material.dart';
import 'package:myapp/Views/categories/categories_screen.dart';
import 'package:myapp/core/constante/donnees_exemple.dart';
import 'package:myapp/core/utiles/outils_interface.dart';
import 'package:myapp/Views/rendez_vous/rendezvous_details_screen.dart';

/// Écran listant les médecins d'une catégorie.
/// Bouton AppBar pour revenir à l'écran des catégories.
class CategoryDoctorsScreen extends StatelessWidget {
  const CategoryDoctorsScreen({super.key, required this.category});
  final Category category;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final doctors = DonneesExemple.doctors.where((d) => d.categoryId == category.id).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.label),
        actions: [
          IconButton(
            tooltip: 'Catégories',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CategoriesScreen()),
              );
            },
            icon: const Icon(Icons.grid_view_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          ClipRRect(
            borderRadius: OutilsInterface.radius24,
            child: Stack(
              children: [
                SizedBox(height: 140, width: double.infinity, child: ImageReseau(url: category.imageUrl)),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.black.withValues(alpha: 0.55),
                          Colors.black.withValues(alpha: 0.05),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: scheme.primaryContainer,
                        child: Icon(category.icon, color: scheme.onPrimaryContainer),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Médecins • ${category.label}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...doctors.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DoctorListTileCategory(
                doctor: d,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => RendezVousDetailsScreen(doctor: d)),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Ligne médecin pour l'écran "Médecins par catégorie".
class DoctorListTileCategory extends StatelessWidget {
  const DoctorListTileCategory({super.key, required this.doctor, required this.onTap});
  final Doctor doctor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final category = DonneesExemple.categorieParId(doctor.categoryId);
    return InkWell(
      onTap: onTap,
      borderRadius: OutilsInterface.radius24,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: OutilsInterface.radius24,
          border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
          boxShadow: OutilsInterface.ombreDouce(scheme),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 70,
              height: 70,
              child: ImageReseau(url: doctor.photoUrl, borderRadius: OutilsInterface.radius20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 2),
                  Text(doctor.hospital, style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Chip(
                        avatar: Icon(category.icon, size: 18, color: scheme.primary),
                        label: Text(category.label),
                        visualDensity: VisualDensity.compact,
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star_rounded, size: 18, color: scheme.tertiary),
                          const SizedBox(width: 4),
                          Text('${doctor.rating}'),
                        ],
                      ),
                      Text('${doctor.distanceKm} km', style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
