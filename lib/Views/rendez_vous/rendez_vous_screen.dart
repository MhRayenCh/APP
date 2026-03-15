import 'package:flutter/material.dart';
import 'package:myapp/core/constante/donnees_exemple.dart';
import 'package:myapp/Views/rendez_vous/nouveau_rendezvous_screen.dart';
import 'package:myapp/Views/rendez_vous/rendezvous_details_screen.dart';
import 'package:myapp/core/utiles/outils_interface.dart';

enum FiltreRendezVous { tous, confirmes, enAttente, teleconsultation }

class RendezVousScreen extends StatefulWidget {
  const RendezVousScreen({super.key});

  @override
  State<RendezVousScreen> createState() => _RendezVousScreenState();
}

class _RendezVousScreenState extends State<RendezVousScreen> {
  FiltreRendezVous _filtre = FiltreRendezVous.tous;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final appts = DonneesExemple.rendezVous();

    final filtres = appts.where((a) {
      switch (_filtre) {
        case FiltreRendezVous.tous:
          return true;
        case FiltreRendezVous.confirmes:
          return a.status == 'Confirmé';
        case FiltreRendezVous.enAttente:
          return a.status == 'En attente';
        case FiltreRendezVous.teleconsultation:
          return a.type == 'Téléconsultation';
      }
    }).toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Rendez-vous', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(
                        'Visualisez vos prochains rendez-vous et votre historique, puis ouvrez le détail pour plus d\'infos.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                IconButton.filledTonal(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const NouveauRendezVousScreen()),
                    );
                  },
                  icon: const Icon(Icons.help_center_rounded),
                  tooltip: 'Comment prendre RDV ?',
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ChoiceChip(
                  label: const Text('Tous'),
                  selected: _filtre == FiltreRendezVous.tous,
                  onSelected: (_) => setState(() => _filtre = FiltreRendezVous.tous),
                ),
                ChoiceChip(
                  label: const Text('Confirmés'),
                  selected: _filtre == FiltreRendezVous.confirmes,
                  onSelected: (_) => setState(() => _filtre = FiltreRendezVous.confirmes),
                ),
                ChoiceChip(
                  label: const Text('En attente'),
                  selected: _filtre == FiltreRendezVous.enAttente,
                  onSelected: (_) => setState(() => _filtre = FiltreRendezVous.enAttente),
                ),
                ChoiceChip(
                  label: const Text('Téléconsultation'),
                  selected: _filtre == FiltreRendezVous.teleconsultation,
                  onSelected: (_) => setState(() => _filtre = FiltreRendezVous.teleconsultation),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Expanded(
              child: filtres.isEmpty
                  ? Center(
                      child: Text(
                        'Aucun rendez-vous pour ce filtre.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    )
                  : ListView.separated(
                      itemCount: filtres.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, i) {
                        final a = filtres[i];
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => RendezVousDetailsScreen(doctor: a.doctor)),
                            );
                          },
                          borderRadius: OutilsInterface.radius24,
                          child: Container(
                            padding: const EdgeInsets.all(14),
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
                                  child: ImageReseau(url: a.doctor.photoUrl, borderRadius: OutilsInterface.radius20),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        a.doctor.name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(fontWeight: FontWeight.w800),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(a.doctor.specialty, style: Theme.of(context).textTheme.bodySmall),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Icon(Icons.schedule_rounded, size: 18, color: scheme.onSurfaceVariant),
                                          const SizedBox(width: 6),
                                          Text(
                                            _formatDateTime(a.start),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(color: scheme.onSurfaceVariant),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    _StatusChip(status: a.status),
                                    const SizedBox(height: 8),
                                    Text(a.type, style: Theme.of(context).textTheme.bodySmall),
                                  ],
                                ),
                              ],
                            ),
                          ),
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

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});
  final String status;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = switch (status) {
      'Confirmé' => scheme.primaryContainer,
      'En attente' => scheme.tertiaryContainer,
      _ => scheme.surfaceContainerHighest,
    };
    return Chip(
      label: Text(status),
      backgroundColor: bg,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    );
  }
}

String _formatDateTime(DateTime dt) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(dt.day)}/${two(dt.month)} • ${two(dt.hour)}:${two(dt.minute)}';
}

