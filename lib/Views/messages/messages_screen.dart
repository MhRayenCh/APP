import 'package:flutter/material.dart';
import 'package:myapp/core/utiles/outils_interface.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final conversations = _mockConversations();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Messages', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Échangez avec vos médecins et les équipes de soins (exemple local, sans envoi réel).',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 14),
            TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher une conversation…',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: scheme.surface,
                border: OutlineInputBorder(
                  borderRadius: OutilsInterface.radius20,
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                itemCount: conversations.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final c = conversations[i];
                  return InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => _ChatScreen(title: c.title, preview: c.lastMessage),
                        ),
                      );
                    },
                    borderRadius: OutilsInterface.radius24,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: scheme.surface,
                        borderRadius: OutilsInterface.radius24,
                        border: Border.all(
                          color: scheme.outlineVariant.withValues(alpha: 0.5),
                        ),
                        boxShadow: OutilsInterface.ombreDouce(scheme),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: scheme.primaryContainer,
                            child: Icon(
                              c.icon,
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  c.title,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  c.lastMessage,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyMedium?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                c.time,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 6),
                              if (c.unread > 0)
                                Badge(
                                  label: Text('${c.unread}'),
                                  backgroundColor: scheme.primary,
                                  textColor: Colors.white,
                                ),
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

class _ChatScreen extends StatefulWidget {
  const _ChatScreen({required this.title, required this.preview});
  final String title;
  final String preview;

  @override
  State<_ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<_ChatScreen> {
  final _controller = TextEditingController();
  late List<_Bubble> _bubbles;

  @override
  void initState() {
    super.initState();
    _bubbles = _initialBubblesFor(widget.title, widget.preview);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              itemCount: _bubbles.length,
              itemBuilder: (context, i) {
                final b = _bubbles[i];
                final bg = b.fromMe ? scheme.primary : scheme.surface;
                final fg = b.fromMe ? Colors.white : scheme.onSurface;
                final align =
                    b.fromMe
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start;
                return Column(
                  crossAxisAlignment: align,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      constraints: const BoxConstraints(maxWidth: 320),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(16),
                        border:
                            b.fromMe
                                ? null
                                : Border.all(
                                  color: scheme.outlineVariant.withValues(
                                    alpha: 0.5,
                                  ),
                                ),
                      ),
                      child: Text(b.text, style: TextStyle(color: fg)),
                    ),
                  ],
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: 'Écrire un message…',
                        filled: true,
                        fillColor: scheme.surface,
                        border: OutlineInputBorder(
                          borderRadius: OutilsInterface.radius20,
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton.filled(
                    onPressed: () {
                      final text = _controller.text.trim();
                      if (text.isEmpty) return;
                      setState(() {
                        _bubbles.add(_Bubble(fromMe: true, text: text));
                        _controller.clear();
                      });
                    },
                    icon: const Icon(Icons.send_rounded),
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

@immutable
class _Conversation {
  const _Conversation({
    required this.title,
    required this.lastMessage,
    required this.time,
    required this.unread,
    required this.icon,
  });
  final String title;
  final String lastMessage;
  final String time;
  final int unread;
  final IconData icon;
}

@immutable
class _Bubble {
  const _Bubble({required this.fromMe, required this.text});
  final bool fromMe;
  final String text;
}

List<_Conversation> _mockConversations() => const [
      _Conversation(
        title: 'Clinique El Amal',
        lastMessage: 'Votre rendez-vous de contrôle est confirmé. Merci d’arriver 10 minutes en avance.',
        time: '09:12',
        unread: 1,
        icon: Icons.local_hospital_rounded,
      ),
      _Conversation(
        title: 'Dr. Mehdi Trabelsi',
        lastMessage: 'Les derniers résultats sont rassurants. Nous ajusterons le traitement au prochain RDV.',
        time: 'Hier',
        unread: 0,
        icon: Icons.person_rounded,
      ),
      _Conversation(
        title: 'Support Santé+',
        lastMessage: 'Bonjour Rayen, besoin d’aide pour prendre un rendez-vous ou modifier un créneau ?',
        time: 'Lun',
        unread: 2,
        icon: Icons.support_agent_rounded,
      ),
    ];

List<_Bubble> _initialBubblesFor(String title, String preview) {
  if (title == 'Clinique El Amal') {
    return const [
      _Bubble(fromMe: false, text: 'Bonjour Rayen, votre rendez-vous de contrôle est bien confirmé.'),
      _Bubble(fromMe: false, text: 'Merci d’arriver 10 minutes avant l\'heure prévue.'),
      _Bubble(fromMe: true, text: 'Parfait, merci beaucoup. Est-ce que je dois venir à jeun ?'),
      _Bubble(fromMe: false, text: 'Non, ce n’est pas nécessaire pour ce type de consultation.'),
      _Bubble(fromMe: true, text: 'Très bien, à bientôt.'),
    ];
  }
  if (title == 'Dr. Mehdi Trabelsi') {
    return const [
      _Bubble(fromMe: false, text: 'Bonjour Rayen, j’ai bien reçu vos dernières analyses.'),
      _Bubble(
        fromMe: false,
        text: 'Les résultats sont globalement rassurants, nous ajusterons le traitement au prochain rendez-vous.',
      ),
      _Bubble(fromMe: true, text: 'Merci docteur, dois-je modifier la dose de mon médicament avant le RDV ?'),
      _Bubble(
        fromMe: false,
        text: 'Non, gardez la même dose jusqu’à notre rencontre. Nous ferons le point ensemble.',
      ),
    ];
  }
  if (title == 'Support Santé+') {
    return const [
      _Bubble(
        fromMe: false,
        text: 'Bonjour Rayen 👋\nJe suis l’assistant Santé+. Je peux vous aider à trouver un médecin et un créneau.',
      ),
      _Bubble(
        fromMe: false,
        text:
            'Pour commencer, ouvrez l’onglet "Prendre RDV", choisissez une catégorie puis un médecin.',
      ),
      _Bubble(fromMe: true, text: 'Merci, je vais essayer maintenant.'),
    ];
  }
  // Par défaut : une petite intro générique.
  return [
    _Bubble(fromMe: false, text: preview),
  ];
}
