import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_state.dart';
import '../home/home_screen.dart';
import '../chat/messages_screen.dart';
import '../publish/publish_screen.dart';
import '../favorites/favorites_screen.dart';
import '../profile/profile_screen.dart';

class MainShell extends StatelessWidget {
  final VoidCallback onLogout;
  const MainShell({super.key, required this.onLogout});

  static final List<Widget Function(VoidCallback)> _pages = [
    (_) => const HomeScreen(),
    (_) => const MessagesScreen(),
    (_) => const PublishScreen(),
    (_) => const FavoritesScreen(),
    (logout) => ProfileScreen(onLogout: logout),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, state, _) {
        return Scaffold(
          body: IndexedStack(
            index: state.currentTab,
            children: _pages.map((b) => b(onLogout)).toList(),
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppColors.border2)),
              boxShadow: [BoxShadow(color: Color(0x0C0C1220), blurRadius: 16, offset: Offset(0, -4))],
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _NavItem(icon: Icons.home_outlined, activeIcon: Icons.home_rounded, label: 'Accueil', index: 0, current: state.currentTab, onTap: () => state.setTab(0)),
                    _NavItem(icon: Icons.chat_bubble_outline_rounded, activeIcon: Icons.chat_bubble_rounded, label: 'Messages', index: 1, current: state.currentTab, onTap: () => state.setTab(1), badge: 3),
                    _PublishNavItem(onTap: () => state.setTab(2)),
                    _NavItem(icon: Icons.favorite_border_rounded, activeIcon: Icons.favorite_rounded, label: 'Favoris', index: 3, current: state.currentTab, onTap: () => state.setTab(3)),
                    _NavItem(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, label: 'Profil', index: 4, current: state.currentTab, onTap: () => state.setTab(4)),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final int index;
  final int current;
  final VoidCallback onTap;
  final int? badge;

  const _NavItem({
    required this.icon, required this.activeIcon, required this.label,
    required this.index, required this.current, required this.onTap, this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final active = current == index;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(active ? activeIcon : icon,
                  key: ValueKey(active),
                  size: 24,
                  color: active ? AppColors.orange : AppColors.muted2),
              ),
              if (badge != null) Positioned(
                top: -4, right: -6,
                child: Container(
                  width: 17, height: 17,
                  decoration: BoxDecoration(color: AppColors.orange, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)),
                  child: Center(child: Text('$badge', style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800))),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(fontSize: 10, fontWeight: active ? FontWeight.w700 : FontWeight.w500, color: active ? AppColors.orange : AppColors.muted2),
            child: Text(label),
          ),
        ]),
      ),
    );
  }
}

class _PublishNavItem extends StatelessWidget {
  final VoidCallback onTap;
  const _PublishNavItem({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            color: AppColors.orange,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: AppColors.orange.withOpacity(0.35), blurRadius: 12, offset: const Offset(0, 4))],
          ),
          child: const Icon(Icons.add_rounded, color: Colors.white, size: 26),
        ),
        const SizedBox(height: 3),
        const Text('Publier', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.orange)),
      ]),
    );
  }
}
