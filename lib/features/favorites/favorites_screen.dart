import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_state.dart';
import '../../shared/widgets/listing_card.dart';
import '../listing/listing_detail_screen.dart';
import '../seller/seller_profile_screen.dart';
import '../../data/mock_data.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(builder: (ctx, state, _) {
      final favs = state.favoriteListings;
      return Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text('Favoris', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppColors.orangeLight, borderRadius: BorderRadius.circular(999)),
                child: Text('${favs.length}', style: const TextStyle(color: AppColors.orangeDark, fontSize: 13, fontWeight: FontWeight.w700)),
              )),
            ),
          ],
        ),
        body: favs.isEmpty
            ? const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text('❤️', style: TextStyle(fontSize: 56)),
                SizedBox(height: 16),
                Text('Aucun favori pour l\'instant', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                SizedBox(height: 8),
                Text('Appuyez sur ♡ sur une annonce pour la sauvegarder.', style: TextStyle(fontSize: 14, color: AppColors.muted), textAlign: TextAlign.center),
              ]))
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: favs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (_, i) {
                  final item = favs[i];
                  return ListingCard(
                    item: item,
                    onTap: () => Navigator.of(ctx).push(MaterialPageRoute(builder: (_) => ListingDetailScreen(listing: item))),
                    onChat: () => state.setTab(2),
                    onSellerTap: () {
                      final seller = sellers.firstWhere((s) => s.id == item.sellerId);
                      Navigator.of(ctx).push(MaterialPageRoute(builder: (_) => SellerProfileScreen(seller: seller)));
                    },
                  );
                },
              ),
      );
    });
  }
}
