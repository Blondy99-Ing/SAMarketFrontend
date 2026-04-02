import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_data.dart';
import '../../shared/widgets/widgets.dart';
import '../listing/listing_detail_screen.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback onLogout;
  const ProfileScreen({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    final myListings = listings.where((l) => l.sellerId == 's-1').take(3).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: true,
            backgroundColor: AppColors.bg.withOpacity(0.97),
            title: Text('Mon profil', style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w800)),
            actions: [
              IconButton(icon: const Icon(Icons.settings_outlined), onPressed: () {}),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                // ── Profile header ─────────────────────────
                AppCard(
                  child: Column(children: [
                    const SizedBox(height: 4),
                    Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      AvatarWidget(initials: 'JM', size: 64),
                      const SizedBox(width: 16),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text('Jordan Mbarga', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 3),
                        const Row(children: [
                          Icon(Icons.location_on_outlined, size: 13, color: AppColors.muted),
                          SizedBox(width: 3),
                          Text('Douala, Cameroun', style: TextStyle(fontSize: 13, color: AppColors.muted)),
                        ]),
                        const SizedBox(height: 8),
                        Wrap(spacing: 6, runSpacing: 6, children: [
                          AppBadge.ghost('Vendeur'),
                        ]),
                      ])),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(10)),
                          child: const Text('Modifier', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ]),
                    const SizedBox(height: 16),
                    // Stats row
                    Row(children: [
                      _ProfileStat(value: '18', label: 'Publications'),
                      _ProfileStat(value: '324', label: 'Contacts'),
                      _ProfileStat(value: '78%', label: 'Trust Score'),
                      _ProfileStat(value: '5 min', label: 'Réponse'),
                    ]),
                  ]),
                ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0),

                const SizedBox(height: 16),

                // ── Premium upsell ────────────────────────
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0C1220), Color(0xFF1A2436)],
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(children: [
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Passer à Premium', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      const Text('Boutique certifiable, plus de visibilité et statistiques avancées.',
                        style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12, height: 1.4)),
                      const SizedBox(height: 14),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(10)),
                          child: const Text('Voir les offres', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ])),
                    const Text('⭐', style: TextStyle(fontSize: 40)),
                  ]),
                ).animate().fadeIn(delay: 100.ms),

                const SizedBox(height: 20),

                // ── My publications ───────────────────────
                SectionHeader(title: 'Mes publications récentes', actionLabel: 'Voir tout (18)'),
                const SizedBox(height: 12),

                ...myListings.asMap().entries.map((e) {
                  final item = e.value;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ListingDetailScreen(listing: item))),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.panel,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.border2),
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: Column(
                          children: [
                            // Image header - clickable
                            Stack(
                              children: [
                                NetImage(url: item.image, height: 120, width: double.infinity),
                                Positioned.fill(child: DecoratedBox(
                                  decoration: BoxDecoration(gradient: LinearGradient(
                                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                                    colors: [Colors.transparent, Colors.black.withOpacity(0.35)],
                                    stops: const [0.5, 1.0],
                                  )),
                                )),
                                // Zoom hint
                                Positioned(
                                  bottom: 10, right: 10,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(color: Colors.black.withOpacity(0.55), borderRadius: BorderRadius.circular(999)),
                                    child: const Row(mainAxisSize: MainAxisSize.min, children: [
                                      Icon(Icons.zoom_in_rounded, color: Colors.white, size: 12),
                                      SizedBox(width: 3),
                                      Text("Voir l'annonce", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
                                    ]),
                                  ),
                                ),
                                if (item.badge != null) Positioned(
                                  top: 10, left: 10,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(999)),
                                    child: Text(item.badge!, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                                  ),
                                ),
                              ],
                            ),
                            // Body
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(children: [
                                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(item.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: 3),
                                  Text(item.price, style: const TextStyle(fontSize: 13, color: AppColors.orange, fontWeight: FontWeight.w800)),
                                  const SizedBox(height: 3),
                                  Text('${item.views} vues · ${item.contacts} contacts', style: const TextStyle(fontSize: 11, color: AppColors.muted)),
                                ])),
                                const Icon(Icons.chevron_right_rounded, color: AppColors.muted2),
                              ]),
                            ),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: Duration(milliseconds: 80 * e.key + 150), duration: 350.ms).slideY(begin: 0.06, end: 0),
                  );
                }),

                const SizedBox(height: 20),

                // ── Quick links ───────────────────────────
                AppCard(
                  child: Column(children: [
                    const Align(alignment: Alignment.centerLeft, child: Text('Gestion du compte', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800))),
                    const SizedBox(height: 4),
                    ...[
                      [Icons.store_outlined, 'Mes boutiques', '0 boutiques'],
                      [Icons.bar_chart_rounded, 'Statistiques', 'Pro'],
                      [Icons.verified_outlined, 'Vérification KYC', 'Non vérifié'],
                      [Icons.diamond_outlined, 'Offres Premium', 'Voir'],
                    ].map((item) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(width: 36, height: 36,
                        decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(10)),
                        child: Icon(item[0] as IconData, size: 18, color: AppColors.orange)),
                      title: Text(item[1] as String, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(8)),
                        child: Text(item[2] as String, style: const TextStyle(fontSize: 11, color: AppColors.muted, fontWeight: FontWeight.w600)),
                      ),
                      onTap: () {},
                    )),
                  ]),
                ).animate().fadeIn(delay: 300.ms),

                const SizedBox(height: 16),

                // Logout
                OutlineButton2(
                  label: 'Se déconnecter',
                  icon: Icons.logout_rounded,
                  onTap: onLogout,
                ).animate().fadeIn(delay: 350.ms),

                const SizedBox(height: 80),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String value;
  final String label;
  const _ProfileStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: Column(children: [
      Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
      const SizedBox(height: 2),
      Text(label, style: const TextStyle(fontSize: 10, color: AppColors.muted, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
    ]));
  }
}

// end of file
