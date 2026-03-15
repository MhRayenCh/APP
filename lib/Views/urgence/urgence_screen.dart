import 'package:flutter/material.dart';

/// Page simple d'informations d'urgence (exemple sans backend).
class UrgenceScreen extends StatelessWidget {
  const UrgenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Urgence')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'En cas d\'urgence vitale, appelez immédiatement les numéros officiels.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            Card(
              color: scheme.errorContainer,
              child: ListTile(
                leading: Icon(Icons.local_hospital_rounded, color: scheme.onErrorContainer),
                title: Text('Urgences médicales', style: TextStyle(color: scheme.onErrorContainer)),
                subtitle: Text('Numéro national (exemple) : 190', style: TextStyle(color: scheme.onErrorContainer)),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.phone_in_talk_rounded),
                title: const Text('Conseil médical rapide'),
                subtitle: const Text('Cette section est un exemple d\'interface.'),
              ),
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text('Retour'),
            ),
          ],
        ),
      ),
    );
  }
}

