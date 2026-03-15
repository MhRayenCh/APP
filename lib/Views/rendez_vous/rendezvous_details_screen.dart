import 'package:flutter/material.dart';
import 'package:myapp/core/constante/donnees_exemple.dart';
import 'package:myapp/Views/rendez_vous/rendezvous_confirm_screen.dart';
import 'package:myapp/core/utiles/outils_interface.dart';

class RendezVousDetailsScreen extends StatefulWidget {
  const RendezVousDetailsScreen({super.key, required this.doctor});
  final Doctor doctor;

  @override
  State<RendezVousDetailsScreen> createState() => _RendezVousDetailsScreenState();
}

class _RendezVousDetailsScreenState extends State<RendezVousDetailsScreen> {
  int _selectedDayIndex = 1;
  int _selectedSlotIndex = 2;
  String _type = 'Présentiel';

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final d = widget.doctor;
    final days = _nextDays();
    final slots = const ['09:00', '10:30', '12:00', '14:30', '16:00', '18:00'];

    final chosen = DateTime(
      days[_selectedDayIndex].year,
      days[_selectedDayIndex].month,
      days[_selectedDayIndex].day,
      int.parse(slots[_selectedSlotIndex].split(':')[0]),
      int.parse(slots[_selectedSlotIndex].split(':')[1]),
    );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 260,
            backgroundColor: scheme.surface,
            surfaceTintColor: scheme.surfaceTint,
            title: Text(d.specialty),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  ImageReseau(url: d.photoUrl, borderRadius: BorderRadius.zero),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.35),
                            Colors.black.withValues(alpha: 0.65),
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
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: scheme.primaryContainer,
                            child: Icon(Icons.person_rounded, color: scheme.onPrimaryContainer),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  d.name,
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                const SizedBox(height: 2),
                                Text(d.hospital, style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.star_rounded, size: 18, color: scheme.tertiary),
                                  const SizedBox(width: 4),
                                  Text('${d.rating}', style: Theme.of(context).textTheme.bodyMedium),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text('${d.distanceKm} km', style: Theme.of(context).textTheme.bodySmall),
                            ],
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
                  Text('À propos', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text(d.bio, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
                  const SizedBox(height: 18),
                  Text('Type de consultation', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      ChoiceChip(
                        label: const Text('Présentiel'),
                        selected: _type == 'Présentiel',
                        onSelected: (_) => setState(() => _type = 'Présentiel'),
                      ),
                      ChoiceChip(
                        label: const Text('Téléconsultation'),
                        selected: _type == 'Téléconsultation',
                        onSelected: (_) => setState(() => _type = 'Téléconsultation'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text('Choisir un jour', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 86,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: days.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, i) {
                        final day = days[i];
                        final selected = i == _selectedDayIndex;
                        return InkWell(
                          onTap: () => setState(() => _selectedDayIndex = i),
                          borderRadius: OutilsInterface.radius20,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 78,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: selected ? scheme.primaryContainer : scheme.surface,
                              borderRadius: OutilsInterface.radius20,
                              border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
                              boxShadow: selected ? OutilsInterface.ombreDouce(scheme) : null,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(_weekdayShort(day), style: Theme.of(context).textTheme.labelMedium),
                                const SizedBox(height: 6),
                                Text(
                                  '${day.day}',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text('Créneaux disponibles', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 10),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 2.4,
                    ),
                    itemCount: slots.length,
                    itemBuilder: (context, i) {
                      final selected = i == _selectedSlotIndex;
                      return InkWell(
                        onTap: () => setState(() => _selectedSlotIndex = i),
                        borderRadius: OutilsInterface.radius16,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: selected ? scheme.primary : scheme.surface,
                            borderRadius: OutilsInterface.radius16,
                            border: Border.all(
                              color: selected ? scheme.primary : scheme.outlineVariant.withValues(alpha: 0.5),
                            ),
                          ),
                          child: Text(
                            slots[i],
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  color: selected ? Colors.white : scheme.onSurface,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 18),
                  OutilsInterface.verre(
                    context: context,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Résumé', style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 8),
                              _Meta(icon: Icons.person_rounded, text: d.name),
                              const SizedBox(height: 6),
                              _Meta(icon: Icons.schedule_rounded, text: _formatDateTime(chosen)),
                              const SizedBox(height: 6),
                              _Meta(
                                icon: _type == 'Présentiel' ? Icons.local_hospital_rounded : Icons.videocam_rounded,
                                text: _type == 'Présentiel' ? d.hospital : 'Téléconsultation',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        FilledButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => RendezVousConfirmScreen(
                                  doctor: d,
                                  when: chosen,
                                  type: _type,
                                ),
                              ),
                            );
                          },
                          child: const Text('Continuer'),
                        ),
                      ],
                    ),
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

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text});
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

List<DateTime> _nextDays() {
  final now = DateTime.now();
  final base = DateTime(now.year, now.month, now.day);
  return List.generate(7, (i) => base.add(Duration(days: i)));
}

String _weekdayShort(DateTime dt) {
  const names = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
  final i = dt.weekday - 1;
  return names[i.clamp(0, 6)];
}

String _formatDateTime(DateTime dt) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(dt.day)}/${two(dt.month)} • ${two(dt.hour)}:${two(dt.minute)}';
}

