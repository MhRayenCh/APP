import 'package:flutter/material.dart';
import 'package:myapp/Widgets/lists/accueil_widgets.dart';
import 'package:myapp/Views/categories/category_doctors_screen.dart';
import 'package:myapp/core/constante/donnees_exemple.dart';

/// Écran listant toutes les catégories (spécialités).
/// Un clic sur une catégorie ouvre la liste des médecins de cette catégorie.
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final categories = DonneesExemple.categories;

    return Scaffold(
      appBar: AppBar(title: const Text('Catégories')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choisissez une spécialité',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.25,
                ),
                itemCount: categories.length,
                itemBuilder: (context, i) {
                  final c = categories[i];
                  return CategoryCardAccueil(
                    category: c,
                    width: null,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => CategoryDoctorsScreen(category: c)),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
