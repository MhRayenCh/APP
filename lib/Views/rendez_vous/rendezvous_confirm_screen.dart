import 'package:flutter/material.dart';
import 'package:myapp/core/constante/donnees_exemple.dart';
import 'package:myapp/core/utiles/outils_interface.dart';

class RendezVousConfirmScreen extends StatelessWidget {
  const RendezVousConfirmScreen({
    super.key,
    required this.doctor,
    required this.when,
    required this.type,
  });

  final Doctor doctor;
  final DateTime when;
  final String type;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmation')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          children: [
            OutilsInterface.verre(
              context: context,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 72,
                        height: 72,
                        child: ImageReseau(url: doctor.photoUrl, borderRadius: OutilsInterface.radius20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              doctor.name,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 2),
                            Text(doctor.specialty, style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                      Chip(
                        label: Text(type),
                        backgroundColor: scheme.secondaryContainer,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _Row(icon: Icons.schedule_rounded, text: _formatDateTime(when)),
                  const SizedBox(height: 10),
                  _Row(
                    icon: type == 'Présentiel' ? Icons.place_rounded : Icons.videocam_rounded,
                    text: type == 'Présentiel' ? doctor.hospital : 'Lien de téléconsultation (mock)',
                  ),
                  const SizedBox(height: 10),
                  _Row(icon: Icons.payments_rounded, text: 'Paiement: Sur place (mock)'),
                ],
              ),
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: () {
                showDialog<void>(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text('Rendez-vous réservé'),
                      content: const Text(
                        "Ceci est une démonstration UI (sans backend). Votre rendez-vous est affiché comme “Confirmé”.",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            Navigator.of(context).pop();
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    );
                  },
                );
              },
              icon: const Icon(Icons.check_circle_rounded),
              label: const Text('Confirmer le rendez-vous'),
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              child: const Text('Modifier'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 18, color: scheme.onSurfaceVariant),
        const SizedBox(width: 10),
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

String _formatDateTime(DateTime dt) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(dt.day)}/${two(dt.month)} • ${two(dt.hour)}:${two(dt.minute)}';
}

