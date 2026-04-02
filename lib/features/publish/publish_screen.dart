import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/widgets.dart';

class PublishScreen extends StatefulWidget {
  const PublishScreen({super.key});

  @override
  State<PublishScreen> createState() => _PublishScreenState();
}

class _PublishScreenState extends State<PublishScreen> {
  final _formKey = GlobalKey<FormState>();
  String _selectedType = 'products';
  final _titleCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  bool _loading = false;

  final _types = [
    {'key': 'products', 'label': 'Produit', 'icon': '📦'},
    {'key': 'services', 'label': 'Service', 'icon': '🔧'},
    {'key': 'real_estate', 'label': 'Immobilier', 'icon': '🏠'},
    {'key': 'shops', 'label': 'Boutique', 'icon': '🏪'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Publier une annonce', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Type selector
            const Text('Type d\'annonce', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text2)),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 4, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: 0.9,
              children: _types.map((t) {
                final active = _selectedType == t['key'];
                return GestureDetector(
                  onTap: () => setState(() => _selectedType = t['key']!),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: active ? AppColors.orangeLight : AppColors.panel,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: active ? AppColors.orange : AppColors.border, width: active ? 1.5 : 1),
                    ),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(t['icon']!, style: const TextStyle(fontSize: 24)),
                      const SizedBox(height: 4),
                      Text(t['label']!, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: active ? AppColors.orangeDark : AppColors.text2)),
                    ]),
                  ),
                );
              }).toList(),
            ).animate().fadeIn(delay: 100.ms),

            const SizedBox(height: 20),

            // Photo upload zone
            GestureDetector(
              onTap: () {},
              child: Container(
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.panel,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border, width: 1.5, style: BorderStyle.solid),
                ),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.bg, shape: BoxShape.circle),
                    child: const Icon(Icons.add_photo_alternate_outlined, color: AppColors.muted)),
                  const SizedBox(height: 8),
                  const Text('Ajouter des photos', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  const Text('Jusqu\'à 10 photos · appuyer pour ajouter', style: TextStyle(fontSize: 12, color: AppColors.muted)),
                ]),
              ),
            ).animate().fadeIn(delay: 150.ms),

            const SizedBox(height: 20),

            AppInput(label: 'Titre de l\'annonce', hint: 'Ex : iPhone 13 Pro 256Go – très bon état',
              controller: _titleCtrl, validator: (v) => v?.isEmpty ?? true ? 'Champ requis' : null)
              .animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 14),

            AppInput(label: 'Prix', hint: 'Ex : 150 000 FCFA', controller: _priceCtrl,
              keyboardType: TextInputType.number, validator: (v) => v?.isEmpty ?? true ? 'Champ requis' : null)
              .animate().fadeIn(delay: 240.ms),
            const SizedBox(height: 14),

            AppInput(label: 'Description', hint: 'Décrivez votre annonce en détail…', controller: _descCtrl, maxLines: 4)
              .animate().fadeIn(delay: 280.ms),
            const SizedBox(height: 14),

            // Location
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.panel, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
              child: Row(children: [
                const Icon(Icons.location_on_outlined, size: 18, color: AppColors.orange),
                const SizedBox(width: 10),
                const Expanded(child: Text('Douala', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600))),
                const Text('Modifier', style: TextStyle(fontSize: 13, color: AppColors.orange, fontWeight: FontWeight.w700)),
              ]),
            ).animate().fadeIn(delay: 320.ms),

            const SizedBox(height: 28),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _loading
                  ? Container(height: 52, decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(12)),
                      child: const Center(child: SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))))
                  : PrimaryButton(
                      label: 'Publier l\'annonce',
                      icon: Icons.check_rounded,
                      onTap: () async {
                        if (!(_formKey.currentState?.validate() ?? false)) return;
                        setState(() => _loading = true);
                        await Future.delayed(const Duration(milliseconds: 1200));
                        if (mounted) {
                          setState(() => _loading = false);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('✅ Annonce publiée avec succès !'), backgroundColor: AppColors.green));
                        }
                      },
                    ),
            ).animate().fadeIn(delay: 360.ms),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}
