import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/kamalingo_mascot.dart';
import 'dashboard_screen.dart';
import 'courses_list_screen.dart';
import 'lessons_screen.dart';
import 'quizzes_screen.dart';
import 'media_library_screen.dart';
import 'users_screen.dart';
import 'settings_screen.dart';
import 'login_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;
  bool _isExtended = true;

  final List<NavigationDestination> _destinations = [
    const NavigationDestination(
      icon: Icon(Icons.dashboard_outlined),
      selectedIcon: Icon(Icons.dashboard),
      label: 'Dashboard',
    ),
    const NavigationDestination(
      icon: Icon(Icons.book_outlined),
      selectedIcon: Icon(Icons.book),
      label: 'Cours',
    ),
    const NavigationDestination(
      icon: Icon(Icons.menu_book_outlined),
      selectedIcon: Icon(Icons.menu_book),
      label: 'Leçons',
    ),
    const NavigationDestination(
      icon: Icon(Icons.quiz_outlined),
      selectedIcon: Icon(Icons.quiz),
      label: 'Quiz',
    ),
    const NavigationDestination(
      icon: Icon(Icons.library_music_outlined),
      selectedIcon: Icon(Icons.library_music),
      label: 'Médias',
    ),
    const NavigationDestination(
      icon: Icon(Icons.people_outlined),
      selectedIcon: Icon(Icons.people),
      label: 'Utilisateurs',
    ),
    const NavigationDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
      label: 'Paramètres',
    ),
  ];

  final List<Widget> _screens = [
    const DashboardScreen(),
    const CoursesListScreen(),
    const LessonsScreen(),
    const QuizzesScreen(),
    const MediaLibraryScreen(),
    const UsersScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Navigation Rail (Sidebar)
          NavigationRail(
            extended: _isExtended,
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() => _selectedIndex = index);
            },
            labelType: _isExtended ? NavigationRailLabelType.all : NavigationRailLabelType.none,
            destinations: _destinations.map((dest) {
              return NavigationRailDestination(
                icon: dest.icon,
                selectedIcon: dest.selectedIcon,
                label: Text(dest.label),
              );
            }).toList(),
            leading: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Icon(
                    Icons.school,
                    size: 32,
                    color: AppTheme.primaryOrange,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Kamalingo',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryOrange,
                        ),
                  ),
                ],
              ),
            ),
            trailing: Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: IconButton(
                    icon: Icon(_isExtended ? Icons.chevron_left : Icons.chevron_right),
                    onPressed: () {
                      setState(() => _isExtended = !_isExtended);
                    },
                    tooltip: _isExtended ? 'Réduire' : 'Étendre',
                  ),
                ),
              ),
            ),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          
          // Main Content Area
          Expanded(
            child: Column(
              children: [
                // Top Bar
                _buildTopBar(context),
                const Divider(height: 1),
                
                // Screen Content
                Expanded(
                  child: _screens[_selectedIndex],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      color: Colors.white,
      child: Row(
        children: [
          // Search Bar
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.backgroundLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Rechercher...',
                  prefixIcon: const Icon(Icons.search, size: 20),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          
          // Help Icon (Mascotte popup)
          IconButton(
            icon: const Icon(Icons.help_outline),
            tooltip: 'Aide',
            onPressed: () {
              _showHelpDialog(context);
            },
          ),
          
          const SizedBox(width: 8),
          
          // User Avatar & Menu
          PopupMenuButton<String>(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: AppTheme.primaryOrange,
                      child: const Text(
                        'A',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ),
                const SizedBox(width: 8),
                const Text('Admin User'),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_drop_down, size: 20),
              ],
            ),
            onSelected: (value) {
              if (value == 'logout') {
                // TODO: Implement logout
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person_outline, size: 20),
                    SizedBox(width: 8),
                    Text('Profil'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings_outlined, size: 20),
                    SizedBox(width: 8),
                    Text('Paramètres'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 20, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Déconnexion', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            KamalingoMascotSmall(),
            SizedBox(width: 12),
            Text('Aide - Kamalingo'),
          ],
        ),
        content: const Text(
          'Bienvenue dans le tableau d\'administration Kamalingo!\n\n'
          'Utilisez la barre latérale pour naviguer entre les différentes sections:\n'
          '• Dashboard: Vue d\'ensemble et statistiques\n'
          '• Cours: Gérer vos cours de langue\n'
          '• Leçons: Créer et modifier des leçons\n'
          '• Quiz: Créer des quiz interactifs\n'
          '• Médias: Bibliothèque de fichiers audio et images\n'
          '• Utilisateurs: Gestion des utilisateurs\n'
          '• Paramètres: Configuration de l\'application',
        ),
        actions: [
          TextButton(
            onPressed: null,
            child: Text('Fermer'),
          ),
        ],
      ),
    );
  }
}

