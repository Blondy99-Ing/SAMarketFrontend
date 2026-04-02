import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_state.dart';
import '../../data/mock_data.dart';
import '../../data/models/models.dart';
import '../../shared/widgets/widgets.dart';
import '../../shared/widgets/listing_card.dart';
import '../listing/listing_detail_screen.dart';
import '../seller/seller_profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openListing(BuildContext context, Listing item) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => ListingDetailScreen(listing: item)));
  }

  void _openSeller(BuildContext context, String sellerId) {
    final seller = sellers.firstWhere((s) => s.id == sellerId, orElse: () => sellers.first);
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => SellerProfileScreen(seller: seller)));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(builder: (context, state, _) {
      final displayed = state.filteredListings;
      return CustomScrollView(
        slivers: [
          // ── App bar ─────────────────────────────────────────
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: AppColors.bg.withOpacity(0.96),
            elevation: 0,
            scrolledUnderElevation: 0.5,
            title: Row(children: [
              Text('SAMARKET', style: GoogleFonts.orbitron(fontSize: 17, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
            ]),
            actions: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded, color: AppColors.text)),
              Stack(children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_outlined, color: AppColors.text)),
                Positioned(top: 10, right: 10, child: Container(width: 9, height: 9,
                  decoration: BoxDecoration(color: AppColors.orange, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)))),
              ]),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                // ── Hero card ─────────────────────────────────
                _HeroCard().animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),
                const SizedBox(height: 24),

                // ── Categories ────────────────────────────────
                SectionHeader(title: 'Catégories').animate().fadeIn(delay: 100.ms),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final cat = categories[i];
                      return ChipFilter(
                        label: cat['label']!,
                        active: state.selectedCategory == cat['key'],
                        onTap: () => state.setCategory(cat['key']!),
                      );
                    },
                  ),
                ).animate().fadeIn(delay: 150.ms),

                const SizedBox(height: 24),

                // ── Listings header ───────────────────────────
                SectionHeader(
                  title: displayed.isEmpty ? 'Aucune annonce' : '${displayed.length} annonces',
                  actionLabel: 'Voir tout',
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 4),
              ]),
            ),
          ),

          // ── Listings ────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: ListingCard(
                    item: displayed[i],
                    onTap: () => _openListing(ctx, displayed[i]),
                    onChat: () => context.read<AppState>().setTab(2),
                    onSellerTap: () => _openSeller(ctx, displayed[i].sellerId),
                  ).animate().fadeIn(delay: Duration(milliseconds: 50 * i), duration: 400.ms).slideY(begin: 0.1, end: 0),
                ),
                childCount: displayed.length,
              ),
            ),
          ),
        ],
      );
    });
  }
}

class _HeroCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [Color(0xFF0C1220), Color(0xFF1A2436), Color(0xFFF47F18)],
          stops: [0, 0.5, 1],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: [
          Positioned(right: -20, top: -20, child: Container(
            width: 160, height: 160,
            decoration: BoxDecoration(color: AppColors.orange.withOpacity(0.15), shape: BoxShape.circle),
          )),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: AppColors.orange.withOpacity(0.2), borderRadius: BorderRadius.circular(999)),
                child: const Text('SAMARKET SUPER APP', style: TextStyle(color: Color(0xFFFCD29E), fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
              ),
              const SizedBox(height: 10),
              const Text('Achetez, vendez et\ntrouvez des services 🛍️',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, height: 1.25)),
              const SizedBox(height: 8),
              const Text('Produits • Services • Immobilier • Boutiques',
                style: TextStyle(color: Color(0xFFFDE4C0), fontSize: 12, height: 1.4)),
              const SizedBox(height: 18),
              GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                  child: const Text('Explorer maintenant', style: TextStyle(color: AppColors.dark, fontSize: 13, fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
