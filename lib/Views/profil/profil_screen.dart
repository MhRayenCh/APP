import 'package:flutter/material.dart';
import 'package:myapp/core/utiles/outils_interface.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          Text('Mon profil', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            'Informations de compte stockées uniquement sur cet appareil (exemple).',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: OutilsInterface.radius24,
              border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
              boxShadow: OutilsInterface.ombreDouce(scheme),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: scheme.primaryContainer,
                  child: Icon(Icons.person_rounded, color: scheme.onPrimaryContainer),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rayen',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 2),
                      Text('rayen@email.com', style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                FilledButton.tonal(
                  onPressed: () {},
                  child: const Text('Éditer'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('Mon compte', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          _SettingTile(
            icon: Icons.badge_rounded,
            title: 'Informations personnelles',
            subtitle: 'Nom, date de naissance, contact',
            onTap: () {},
          ),
          const SizedBox(height: 10),
          _SettingTile(
            icon: Icons.health_and_safety_rounded,
            title: 'Dossier santé',
            subtitle: 'Allergies, antécédents (mock)',
            onTap: () {},
          ),
          const SizedBox(height: 10),
          _SettingTile(
            icon: Icons.notifications_active_rounded,
            title: 'Rappels',
            subtitle: 'RDV, hydratation, médicaments (mock)',
            onTap: () {},
          ),
          const SizedBox(height: 18),
          Text('Préférences', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          _SettingTile(
            icon: Icons.lock_rounded,
            title: 'Confidentialité',
            subtitle: 'Contrôles locaux',
            onTap: () {},
          ),
          const SizedBox(height: 10),
          _SettingTile(
            icon: Icons.help_rounded,
            title: 'Aide',
            subtitle: 'FAQ et contact',
            onTap: () {},
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Se déconnecter'),
            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          ),
        ],
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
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
          color: scheme.surface,
          borderRadius: OutilsInterface.radius24,
          border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: OutilsInterface.radius16,
              ),
              child: Icon(icon),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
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

