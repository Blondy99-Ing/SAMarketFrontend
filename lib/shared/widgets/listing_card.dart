import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/models.dart';
import 'widgets.dart';

class ListingCard extends StatefulWidget {
  final Listing item;
  final VoidCallback onTap;
  final VoidCallback onChat;
  final VoidCallback onSellerTap;

  const ListingCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onChat,
    required this.onSellerTap,
  });

  @override
  State<ListingCard> createState() => _ListingCardState();
}

class _ListingCardState extends State<ListingCard> {
  late bool _fav;

  @override
  void initState() {
    super.initState();
    _fav = widget.item.favorite;
  }

  Color _badgeColor(String? badge) {
    switch (badge) {
      case 'Premium': return AppColors.orange;
      case 'Recommandé': return AppColors.blue;
      case 'Certifiée': return AppColors.green;
      case 'Top vente': return AppColors.orange;
      case 'Nouveau': return AppColors.muted;
      case 'Business': return AppColors.blue;
      case 'Promo': return AppColors.orange;
      case 'Top': return AppColors.green;
      case 'Boost': return AppColors.orangeDark;
      default: return AppColors.muted;
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Material(
      color: AppColors.panel,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border2),
            boxShadow: const [BoxShadow(color: Color(0x0A0C1220), blurRadius: 8, offset: Offset(0, 2))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Image (clickable) ────────────────────────────
              GestureDetector(
                onTap: widget.onTap,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Stack(
                    children: [
                      NetImage(url: item.image, height: 170, width: double.infinity),
                      // gradient
                      Positioned.fill(child: DecoratedBox(
                        decoration: BoxDecoration(gradient: LinearGradient(
                          begin: Alignment.topCenter, end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black.withOpacity(0.25)],
                          stops: const [0.5, 1.0],
                        )),
                      )),
                      // Badge
                      if (item.badge != null) Positioned(
                        top: 10, left: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _badgeColor(item.badge),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(item.badge!, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                        ),
                      ),
                      // Verified
                      if (item.verified) Positioned(
                        top: item.badge != null ? 38 : 10, left: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: AppColors.greenSoft, borderRadius: BorderRadius.circular(999)),
                          child: const Text('✓ Vérifié', style: TextStyle(color: Color(0xFF079C5F), fontSize: 11, fontWeight: FontWeight.w700)),
                        ),
                      ),
                      // Zoom hint
                      Positioned(
                        bottom: 10, right: 48,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: Colors.black.withOpacity(0.55), borderRadius: BorderRadius.circular(999)),
                          child: const Text('🔍 Voir détails', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
                        ),
                      ),
                      // Fav button
                      Positioned(
                        bottom: 8, right: 8,
                        child: GestureDetector(
                          onTap: () => setState(() { _fav = !_fav; item.favorite = _fav; }),
                          child: Container(
                            width: 36, height: 36,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(999),
                              boxShadow: const [BoxShadow(color: Color(0x1A0C1220), blurRadius: 6)],
                            ),
                            child: Icon(_fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                              size: 18, color: _fav ? Colors.red : AppColors.muted2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // ── Body ─────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, height: 1.3), maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text(item.subtitle, style: const TextStyle(fontSize: 12, color: AppColors.muted, height: 1.3), maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item.price, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.orange)),
                        Row(children: [
                          const Icon(Icons.location_on_outlined, size: 13, color: AppColors.muted),
                          const SizedBox(width: 2),
                          Text(item.city, style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w500)),
                        ]),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Seller chip
                        GestureDetector(
                          onTap: widget.onSellerTap,
                          child: Row(children: [
                            AvatarWidget(initials: item.seller.substring(0, 2).toUpperCase(), size: 28),
                            const SizedBox(width: 6),
                            Text(item.seller, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.text2)),
                          ]),
                        ),
                        // Chat button
                        GestureDetector(
                          onTap: widget.onChat,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(10)),
                            child: const Row(mainAxisSize: MainAxisSize.min, children: [
                              Icon(Icons.chat_bubble_outline_rounded, color: Colors.white, size: 13),
                              SizedBox(width: 4),
                              Text('Contacter', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                            ]),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
