import 'package:flutter/material.dart';
import 'package:myapp/Views/accueil/accueil_screen.dart';
import 'package:myapp/Views/rendez_vous/rendez_vous_screen.dart';
import 'package:myapp/Views/messages/messages_screen.dart';
import 'package:myapp/Views/profil/profil_screen.dart';

class NavigationShell extends StatefulWidget {
  const NavigationShell({super.key});

  @override
  State<NavigationShell> createState() => _NavigationShellState();
}

class _NavigationShellState extends State<NavigationShell> {
  int _selectedIndex = 0;

  void _goToPrendreRdv() {
    setState(() {
      _selectedIndex = 2;
    });
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return AccueilScreen(onNavigateToPrendreRdv: _goToPrendreRdv);
      case 1:
        return const MessagesScreen();
      case 2:
        return const RendezVousScreen();
      case 3:
      default:
        return const ProfilScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      extendBody: true,

      body: _buildBody(),

      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: NavigationBar(
              height: 68,
              backgroundColor: scheme.surface.withValues(alpha: 0.95),
              indicatorColor: scheme.primaryContainer,
              selectedIndex: _selectedIndex,
              onDestinationSelected:
                  (index) => setState(() => _selectedIndex = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_rounded),
                  label: 'Accueil',
                ),
                NavigationDestination(
                  icon: Icon(Icons.chat_bubble_rounded),
                  label: 'Messages',
                ),
                NavigationDestination(
                  icon: Icon(Icons.calendar_month_rounded),
                  label: 'Prendre RDV',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_rounded),
                  label: 'Profil',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
