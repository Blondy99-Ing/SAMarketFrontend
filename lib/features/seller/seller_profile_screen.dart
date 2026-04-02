import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_data.dart';
import '../../data/models/models.dart';
import '../../shared/widgets/widgets.dart';
import '../../shared/widgets/listing_card.dart';
import '../listing/listing_detail_screen.dart';

class SellerProfileScreen extends StatefulWidget {
  final Seller seller;
  const SellerProfileScreen({super.key, required this.seller});

  @override
  State<SellerProfileScreen> createState() => _SellerProfileScreenState();
}

class _SellerProfileScreenState extends State<SellerProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabs;

  @override
  void initState() { super.initState(); _tabs = TabController(length: 3, vsync: this); }
  @override
  void dispose() { _tabs.dispose(); super.dispose(); }

  List<Listing> get _listings => listings.where((l) => l.sellerId == widget.seller.id).toList();
  List<Review> get _reviews => reviews.where((r) => r.targetId == widget.seller.id).toList();
  Shop? get _shop {
    if (widget.seller.shopId == null) return null;
    try { return shops.firstWhere((s) => s.id == widget.seller.shopId); } catch (_) { return null; }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.seller;
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: AppColors.bg.withOpacity(0.97),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
              onPressed: () => Navigator.of(context).pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(fit: StackFit.expand, children: [
                NetImage(url: s.cover),
                DecoratedBox(decoration: BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.7)]),
                )),
                Positioned(bottom: 16, left: 16, right: 16, child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AvatarWidget(initials: s.avatar, size: 56),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Text(s.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                        if (s.verified) ...[const SizedBox(width: 6), const Icon(Icons.verified_rounded, color: Color(0xFF60A5FA), size: 18)],
                      ]),
                      Text('${s.type} · ${s.city}', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13)),
                    ])),
                    if (s.premium) const PremiumBadge(),
                  ],
                )),
              ]),
            ),
          ),
        ],
        body: Column(
          children: [
            // ── Tabs ──────────────────────────────────────────
            Container(
              color: AppColors.panel,
              child: TabBar(
                controller: _tabs,
                labelColor: AppColors.orange,
                unselectedLabelColor: AppColors.muted,
                indicatorColor: AppColors.orange,
                labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                tabs: const [Tab(text: 'Publications'), Tab(text: 'À propos'), Tab(text: 'Avis')],
              ),
            ),
            Expanded(child: TabBarView(
              controller: _tabs,
              children: [
                _PublicationsTab(listings: _listings, shop: _shop),
                _AboutTab(seller: s),
                _ReviewsTab(reviews: _reviews, seller: s),
              ],
            )),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
        decoration: const BoxDecoration(color: AppColors.panel, border: Border(top: BorderSide(color: AppColors.border2))),
        child: Row(children: [
          Expanded(child: OutlineButton2(label: 'Appeler', icon: Icons.phone_outlined, onTap: () {})),
          const SizedBox(width: 10),
          Expanded(child: PrimaryButton(label: 'Contacter', onTap: () {})),
        ]),
      ),
    );
  }
}

// ── Publications tab ───────────────────────────────────────────
class _PublicationsTab extends StatelessWidget {
  final List<Listing> listings;
  final Shop? shop;

  const _PublicationsTab({required this.listings, this.shop});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Shop link
        if (shop != null) ...[
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.orangeLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.orangeMid),
              ),
              child: Row(children: [
                Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(12)),
                  child: Center(child: Text(shop!.logo, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(shop!.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
                  Text('${shop!.articleCount} articles · ${shop!.category}', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                ])),
                const Icon(Icons.chevron_right_rounded, color: AppColors.orange),
              ]),
            ),
          ),
        ],

        if (listings.isEmpty)
          const Center(child: Padding(
            padding: EdgeInsets.all(40),
            child: Column(children: [
              Text('📭', style: TextStyle(fontSize: 48)),
              SizedBox(height: 12),
              Text('Aucune publication pour l\'instant.', style: TextStyle(fontSize: 14, color: AppColors.muted)),
            ]),
          ))
        else
          ...listings.asMap().entries.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: ListingCard(
              item: e.value,
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ListingDetailScreen(listing: e.value))),
              onChat: () {},
              onSellerTap: () {},
            ).animate().fadeIn(delay: Duration(milliseconds: 50 * e.key), duration: 350.ms).slideY(begin: 0.08, end: 0),
          )),
      ],
    );
  }
}

// ── About tab ──────────────────────────────────────────────────
class _AboutTab extends StatelessWidget {
  final Seller seller;
  const _AboutTab({required this.seller});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Bio', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          Text(seller.bio, style: const TextStyle(fontSize: 14, color: AppColors.text2, height: 1.6)),
        ])),
        const SizedBox(height: 12),
        AppCard(child: Column(children: [
          const Align(alignment: Alignment.centerLeft, child: Text('Informations', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800))),
          const SizedBox(height: 10),
          ...[
            ['Ville', seller.city],
            ['Téléphone', seller.phone],
            ['Membre depuis', seller.memberSince],
            ['Temps de réponse', seller.responseTime],
            ['Taux de réponse', seller.responseRate],
            ['Total vues', seller.totalViews.toString()],
          ].map((r) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(r[0], style: const TextStyle(fontSize: 14, color: AppColors.muted, fontWeight: FontWeight.w600)),
              Text(r[1], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            ]),
          )),
        ])),
        const SizedBox(height: 80),
      ],
    );
  }
}

// ── Reviews tab ────────────────────────────────────────────────
class _ReviewsTab extends StatelessWidget {
  final List<Review> reviews;
  final Seller seller;
  const _ReviewsTab({required this.reviews, required this.seller});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(child: Column(children: [
          Text('${seller.rating}', style: const TextStyle(fontSize: 44, fontWeight: FontWeight.w800)),
          StarRating(rating: seller.rating, count: seller.reviewCount),
        ])),
        const SizedBox(height: 20),
        if (reviews.isEmpty)
          const Center(child: Text('Aucun avis pour l\'instant.', style: TextStyle(color: AppColors.muted)))
        else
          ...reviews.map((r) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AppCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(r.author, style: const TextStyle(fontWeight: FontWeight.w700)),
                Text(r.date, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              ]),
              const SizedBox(height: 6),
              StarRating(rating: r.rating),
              const SizedBox(height: 8),
              Text(r.text, style: const TextStyle(fontSize: 14, color: AppColors.text2, height: 1.5)),
            ])),
          )),
        const SizedBox(height: 80),
      ],
    );
  }
}
