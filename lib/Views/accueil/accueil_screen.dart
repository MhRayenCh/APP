import 'package:flutter/material.dart';
import 'package:myapp/Widgets/lists/accueil_widgets.dart';
import 'package:myapp/Views/categories/categories_screen.dart';
import 'package:myapp/Views/categories/category_doctors_screen.dart';
import 'package:myapp/core/constante/donnees_exemple.dart';
import 'package:myapp/Views/conseils/ecran_detail_conseil.dart';
import 'package:myapp/core/utiles/outils_interface.dart';
import 'package:myapp/Views/rendez_vous/rendezvous_details_screen.dart';
import 'package:myapp/Views/urgence/urgence_screen.dart';

/// Écran d'accueil : recherche, catégories, prochain RDV, médecins, conseils santé.
class AccueilScreen extends StatefulWidget {
  const AccueilScreen({super.key, required this.onNavigateToPrendreRdv});

  final VoidCallback onNavigateToPrendreRdv;

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  String? _selectedCategoryId;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final doctors = DonneesExemple.doctors;
    final categories = DonneesExemple.categories;
    final appts = DonneesExemple.rendezVous();
    final tips = DonneesExemple.tips;

    final q = _searchCtrl.text.trim().toLowerCase();
    final filteredDoctors = doctors.where((d) {
      final matchesCategory = _selectedCategoryId == null || d.categoryId == _selectedCategoryId;
      if (!matchesCategory) return false;
      if (q.isEmpty) return true;
      final hay = '${d.name} ${d.specialty} ${d.hospital}'.toLowerCase();
      return hay.contains(q);
    }).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Bonjour, Rayen', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(
                      "On s'occupe de votre santé aujourd’hui.",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              CircleAvatar(
                radius: 22,
                backgroundColor: scheme.primaryContainer,
                child: Icon(Icons.person_rounded, color: scheme.onPrimaryContainer),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SearchBarAccueil(
            controller: _searchCtrl,
            onChanged: (_) => setState(() {}),
            onClear: () => setState(() => _searchCtrl.clear()),
          ),
          const SizedBox(height: 14),
          QuickActionsAccueil(
            onBook: widget.onNavigateToPrendreRdv,
            onUrgence: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const UrgenceScreen()),
              );
            },
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Catégories', style: Theme.of(context).textTheme.titleMedium),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const CategoriesScreen()),
                  );
                },
                child: const Text('Tout'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChip(
                    label: const Text('Tous'),
                    selected: _selectedCategoryId == null,
                    onSelected: (_) => setState(() => _selectedCategoryId = null),
                  ),
                ),
                ...categories.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ChoiceChip(
                      label: Text(c.label),
                      selected: _selectedCategoryId == c.id,
                      onSelected: (_) => setState(() => _selectedCategoryId = c.id),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 118,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final c = categories[index];
                return CategoryCardAccueil(
                  category: c,
                  width: 170,
                  onTap: () {
                    setState(() => _selectedCategoryId = c.id);
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CategoryDoctorsScreen(category: c),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          OutilsInterface.verre(
            context: context,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Prochain rendez-vous', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      if (appts.isEmpty)
                        Text(
                          'Aucun rendez-vous planifié.',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                        )
                      else ...[
                        Text(
                          '${appts.first.doctor.name} • ${appts.first.doctor.specialty}',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 6),
                        MetaRowAccueil(
                          icon: Icons.schedule_rounded,
                          text: formatAppointmentDateTime(appts.first.start),
                        ),
                        const SizedBox(height: 4),
                        MetaRowAccueil(
                          icon: Icons.place_rounded,
                          text: appts.first.location,
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => RendezVousDetailsScreen(doctor: appts.first.doctor),
                                ),
                              );
                            },
                            icon: const Icon(Icons.visibility_rounded),
                            label: const Text('Voir les détails'),
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: OutilsInterface.radius20),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 110,
                  height: 120,
                  child: ImageReseau(
                    url:
                        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=900&q=60',
                    borderRadius: OutilsInterface.radius20,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                q.isEmpty && _selectedCategoryId == null ? 'Médecins recommandés' : 'Résultats médecins',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              TextButton(
                onPressed: () {
                  if (_selectedCategoryId != null) {
                    final cat = categories.firstWhere((c) => c.id == _selectedCategoryId);
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => CategoryDoctorsScreen(category: cat)),
                    );
                  } else {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const CategoriesScreen()),
                    );
                  }
                },
                child: const Text('Voir tout'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (filteredDoctors.isEmpty)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: OutilsInterface.radius24,
                border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
              ),
              child: Text(
                'Aucun médecin trouvé. Essayez un autre mot-clé.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
              ),
            )
          else
            SizedBox(
              height: 210,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filteredDoctors.length.clamp(0, 12),
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final d = filteredDoctors[index];
                  return DoctorCardAccueil(
                    doctor: d,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => RendezVousDetailsScreen(doctor: d)),
                      );
                    },
                  );
                },
              ),
            ),
          const SizedBox(height: 18),
          Text('Conseils santé', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          ...tips.expand(
            (t) => [
              TipCardAccueil(
                title: t.title,
                subtitle: t.subtitle,
                imageUrl: t.imageUrl,
                onOpen: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => EcranDetailConseil(conseil: t)),
                  );
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        ],
      ),
    );
  }
}
