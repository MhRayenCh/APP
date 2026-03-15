import 'package:flutter/material.dart';

/// Écran explicatif : comment prendre un rendez-vous avec un médecin.
class NouveauRendezVousScreen extends StatelessWidget {
  const NouveauRendezVousScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Comment prendre un rendez-vous ?')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Étapes pour réserver un rendez-vous dans l’application :',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            _Etape(
              index: 1,
              title: 'Choisissez une catégorie',
              description:
                  'Depuis la page d’accueil, sélectionnez la catégorie (cardiologie, généraliste, etc.) qui correspond à votre besoin.',
            ),
            const SizedBox(height: 10),
            _Etape(
              index: 2,
              title: 'Sélectionnez un médecin',
              description:
                  'Consultez la fiche des médecins (note, distance, spécialité) puis appuyez sur celui qui vous convient.',
            ),
            const SizedBox(height: 10),
            _Etape(
              index: 3,
              title: 'Choisissez un créneau',
              description:
                  'Sur l’écran de détail du médecin, choisissez le jour, l’heure et le type de rendez-vous (présentiel ou téléconsultation).',
            ),
            const SizedBox(height: 10),
            _Etape(
              index: 4,
              title: 'Confirmez le rendez-vous',
              description:
                  'Vérifiez le récapitulatif (lieu, date, heure) puis validez. Le rendez-vous apparaîtra dans l’onglet Rendez-vous.',
            ),
            const Spacer(),
            Text(
              'Cette page est un exemple d’aide. Dans une vraie app, cette partie pourrait contenir des vidéos, FAQ ou chat en direct.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _Etape extends StatelessWidget {
  const _Etape({required this.index, required this.title, required this.description});

  final int index;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: scheme.primaryContainer,
          child: Text(
            '$index',
            style: TextStyle(color: scheme.onPrimaryContainer, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(description, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}

