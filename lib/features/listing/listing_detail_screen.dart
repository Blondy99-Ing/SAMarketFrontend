import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_data.dart';
import '../../data/models/models.dart';
import '../../shared/widgets/widgets.dart';
import '../../shared/widgets/photo_carousel.dart';
import '../../shared/widgets/listing_card.dart';
import '../seller/seller_profile_screen.dart';

class ListingDetailScreen extends StatefulWidget {
  final Listing listing;
  const ListingDetailScreen({super.key, required this.listing});

  @override
  State<ListingDetailScreen> createState() => _ListingDetailScreenState();
}

class _ListingDetailScreenState extends State<ListingDetailScreen> {
  late bool _fav;

  @override
  void initState() { super.initState(); _fav = widget.listing.favorite; }

  Seller get _seller => sellers.firstWhere((s) => s.id == widget.listing.sellerId, orElse: () => sellers.first);

  List<Listing> get _related => listings
      .where((l) => l.id != widget.listing.id && l.sellerId == widget.listing.sellerId)
      .take(3).toList();

  Color _badgeColor(String? b) {
    switch (b) {
      case 'Premium': return AppColors.orange;
      case 'Recommandé': return AppColors.blue;
      case 'Certifiée': case 'Top': return AppColors.green;
      default: return AppColors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.listing;
    final seller = _seller;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          // ── App bar ─────────────────────────────────────────
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.bg.withOpacity(0.97),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
              onPressed: () => Navigator.of(context).pop(),
            ),
            actions: [
              IconButton(
                icon: Icon(_fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: _fav ? Colors.red : AppColors.muted),
                onPressed: () => setState(() { _fav = !_fav; item.favorite = _fav; }),
              ),
              IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                // ── Photo carousel ───────────────────────────
                PhotoCarousel(
                  images: item.images.isNotEmpty ? item.images : [item.image],
                  height: 280,
                ).animate().fadeIn(duration: 400.ms),

                const SizedBox(height: 20),

                // ── Badges + title ───────────────────────────
                Wrap(spacing: 8, runSpacing: 6, children: [
                  if (item.badge != null) Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(color: _badgeColor(item.badge), borderRadius: BorderRadius.circular(999)),
                    child: Text(item.badge!, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                  if (item.verified) const VerifiedBadge(),
                  if (item.condition.isNotEmpty) AppBadge.ghost(item.condition),
                ]).animate().fadeIn(delay: 100.ms),

                const SizedBox(height: 12),

                Text(item.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, height: 1.2))
                  .animate().fadeIn(delay: 150.ms),
                const SizedBox(height: 6),
                Text(item.subtitle, style: const TextStyle(fontSize: 14, color: AppColors.muted, height: 1.4))
                  .animate().fadeIn(delay: 180.ms),

                // Real estate extras
                if (item.type == 'real_estate') ...[
                  const SizedBox(height: 10),
                  Wrap(spacing: 8, runSpacing: 6, children: [
                    if (item.propertyType != null) AppBadge.ghost('🏠 ${item.propertyType}'),
                    if (item.surface != null) AppBadge.ghost('📐 ${item.surface}'),
                    if (item.rooms != null) AppBadge.ghost('🛏 ${item.rooms} chambre${item.rooms! > 1 ? 's' : ''}'),
                    if (item.furnished == true) AppBadge.green('✓ Meublé'),
                  ]),
                ],

                const SizedBox(height: 16),

                // Price + City
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item.price, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.orange)),
                    Row(children: [
                      const Icon(Icons.location_on_outlined, size: 15, color: AppColors.muted),
                      const SizedBox(width: 3),
                      Text(item.city, style: const TextStyle(fontSize: 13, color: AppColors.muted, fontWeight: FontWeight.w600)),
                    ]),
                  ],
                ).animate().fadeIn(delay: 200.ms),

                const SizedBox(height: 20),
                const Divider(color: AppColors.border2),
                const SizedBox(height: 16),

                // ── Stats ─────────────────────────────────────
                Row(children: [
                  _StatChip(icon: Icons.remove_red_eye_outlined, value: '${item.visits}', label: 'Visites'),
                  const SizedBox(width: 10),
                  _StatChip(icon: Icons.phone_outlined, value: '${item.contacts}', label: 'Contacts'),
                  const SizedBox(width: 10),
                  _StatChip(icon: Icons.access_time_rounded, value: item.postedAt, label: 'Publié'),
                  const SizedBox(width: 10),
                  _StatChip(icon: Icons.verified_outlined, value: item.verified ? 'Vérifié' : 'Standard', label: 'Statut'),
                ]).animate().fadeIn(delay: 220.ms),

                const SizedBox(height: 20),

                // ── Description ───────────────────────────────
                AppCard(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Description', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border2)),
                      child: Text(item.description, style: const TextStyle(fontSize: 14, color: AppColors.text2, height: 1.65)),
                    ),
                    if (item.address.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Row(children: [
                        const Icon(Icons.location_on_outlined, size: 15, color: AppColors.muted),
                        const SizedBox(width: 4),
                        Text(item.address, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
                      ]),
                    ],
                    if (item.tags.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Wrap(spacing: 6, runSpacing: 6, children: item.tags.map((t) => AppBadge.ghost('#$t')).toList()),
                    ],
                  ]),
                ).animate().fadeIn(delay: 250.ms),

                const SizedBox(height: 14),

                // ── Seller ────────────────────────────────────
                AppCard(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(item.type == 'real_estate' ? 'Propriétaire / Agence' : 'Vendeur',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 14),
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => SellerProfileScreen(seller: seller))),
                      child: Row(children: [
                        AvatarWidget(initials: seller.avatar, size: 46),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [
                            Text(seller.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                            if (seller.verified) ...[const SizedBox(width: 6), const Text('✓', style: TextStyle(color: AppColors.blue, fontSize: 14, fontWeight: FontWeight.w800))],
                          ]),
                          const SizedBox(height: 2),
                          Text('${seller.type} · ${seller.city}', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                          const SizedBox(height: 4),
                          StarRating(rating: seller.rating, count: seller.reviewCount),
                        ])),
                        const Icon(Icons.chevron_right_rounded, color: AppColors.muted2),
                      ]),
                    ),
                    const SizedBox(height: 12),
                    Wrap(spacing: 8, runSpacing: 6, children: [
                      AppBadge.ghost('⚡ Répond en ${seller.responseTime}'),
                      AppBadge.ghost('📊 ${seller.responseRate} de réponse'),
                      AppBadge.ghost('📅 Depuis ${seller.memberSince}'),
                    ]),
                    const SizedBox(height: 14),
                    Row(children: [
                      Expanded(child: OutlineButton2(label: 'Appeler', icon: Icons.phone_outlined, onTap: () {})),
                      const SizedBox(width: 10),
                      Expanded(child: PrimaryButton(label: 'Contacter', icon: Icons.chat_bubble_outline_rounded, onTap: () {})),
                    ]),
                  ]),
                ).animate().fadeIn(delay: 300.ms),

                const SizedBox(height: 14),

                // ── Related ───────────────────────────────────
                if (_related.isNotEmpty) ...[
                  SectionHeader(title: 'Autres annonces de ${item.seller}'),
                  const SizedBox(height: 12),
                  ..._related.map((r) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ListingCard(
                      item: r,
                      onTap: () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => ListingDetailScreen(listing: r))),
                      onChat: () {},
                      onSellerTap: () {},
                    ),
                  )),
                ],

                const SizedBox(height: 80),
              ]),
            ),
          ),
        ],
      ),

      // ── Bottom CTA ──────────────────────────────────────────
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
        decoration: BoxDecoration(
          color: AppColors.panel,
          border: const Border(top: BorderSide(color: AppColors.border2)),
          boxShadow: const [BoxShadow(color: Color(0x140C1220), blurRadius: 12, offset: Offset(0, -4))],
        ),
        child: Row(children: [
          Expanded(child: OutlineButton2(label: 'Appeler', icon: Icons.phone_outlined, onTap: () {})),
          const SizedBox(width: 12),
          Expanded(child: PrimaryButton(label: 'Envoyer un message', onTap: () {})),
        ]),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatChip({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(color: AppColors.panel, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border2)),
        child: Column(children: [
          Icon(icon, size: 16, color: AppColors.orange),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800), maxLines: 1, overflow: TextOverflow.ellipsis),
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.muted, fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }
}
