import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/widgets.dart';
import '../../core/theme/app_theme.dart';

class PhotoCarousel extends StatefulWidget {
  final List<String> images;
  final double height;

  const PhotoCarousel({super.key, required this.images, this.height = 260});

  @override
  State<PhotoCarousel> createState() => _PhotoCarouselState();
}

class _PhotoCarouselState extends State<PhotoCarousel> {
  final PageController _ctrl = PageController();
  int _current = 0;

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _openLightbox(int startIndex) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black.withOpacity(0.95),
        pageBuilder: (_, __, ___) => _LightboxScreen(images: widget.images, startIndex: startIndex),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.images.length;
    return Column(
      children: [
        GestureDetector(
          onTap: () => _openLightbox(_current),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                SizedBox(
                  height: widget.height,
                  child: PageView.builder(
                    controller: _ctrl,
                    itemCount: total,
                    onPageChanged: (i) => setState(() => _current = i),
                    itemBuilder: (_, i) => NetImage(url: widget.images[i], height: widget.height),
                  ),
                ),
                // Gradient
                Positioned.fill(child: DecoratedBox(
                  decoration: BoxDecoration(gradient: LinearGradient(
                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.3)],
                    stops: const [0.5, 1.0],
                  )),
                )),
                // Counter
                if (total > 1) Positioned(
                  top: 12, right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text('${_current + 1} / $total',
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                  ),
                ),
                // Zoom hint
                Positioned(
                  bottom: 12, left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(Icons.zoom_in_rounded, color: Colors.white, size: 14),
                      SizedBox(width: 4),
                      Text('Toucher pour agrandir', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                    ]),
                  ),
                ),
                // Dots
                if (total > 1) Positioned(
                  bottom: 14, left: 0, right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(total, (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _current ? 20 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: i == _current ? AppColors.orange : Colors.white.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    )),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Thumbnail strip
        if (total > 2) ...[
          const SizedBox(height: 10),
          SizedBox(
            height: 60,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: total,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => GestureDetector(
                onTap: () { _ctrl.animateToPage(i, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut); },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 72, height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: i == _current ? AppColors.orange : Colors.transparent,
                      width: 2.5,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Opacity(
                      opacity: i == _current ? 1.0 : 0.6,
                      child: NetImage(url: widget.images[i], width: 72, height: 60),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ── Lightbox ───────────────────────────────────────────────────
class _LightboxScreen extends StatefulWidget {
  final List<String> images;
  final int startIndex;
  const _LightboxScreen({required this.images, required this.startIndex});

  @override
  State<_LightboxScreen> createState() => _LightboxScreenState();
}

class _LightboxScreenState extends State<_LightboxScreen> {
  late PageController _ctrl;
  late int _current;

  @override
  void initState() {
    super.initState();
    _current = widget.startIndex;
    _ctrl = PageController(initialPage: widget.startIndex);
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.images.length;
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.96),
      body: Stack(
        children: [
          // Images
          PageView.builder(
            controller: _ctrl,
            itemCount: total,
            onPageChanged: (i) => setState(() => _current = i),
            itemBuilder: (_, i) => Center(
              child: InteractiveViewer(
                child: NetImage(url: widget.images[i]),
              ),
            ),
          ),
          // Close button
          Positioned(
            top: MediaQuery.of(context).padding.top + 8, right: 16,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                width: 42, height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Icon(Icons.close, color: Colors.white, size: 20),
              ),
            ),
          ),
          // Counter
          Positioned(
            top: MediaQuery.of(context).padding.top + 14, left: 0, right: 0,
            child: Center(child: Text('${_current + 1} / $total',
              style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700))),
          ),
          // Arrows
          if (total > 1) ...[
            Positioned(
              left: 12, top: 0, bottom: 0,
              child: Center(child: _NavBtn(
                icon: Icons.chevron_left,
                onTap: () => _ctrl.previousPage(duration: const Duration(milliseconds: 280), curve: Curves.easeInOut),
              )),
            ),
            Positioned(
              right: 12, top: 0, bottom: 0,
              child: Center(child: _NavBtn(
                icon: Icons.chevron_right,
                onTap: () => _ctrl.nextPage(duration: const Duration(milliseconds: 280), curve: Curves.easeInOut),
              )),
            ),
          ],
          // Thumbnails strip
          if (total > 1) Positioned(
            bottom: MediaQuery.of(context).padding.bottom + 16, left: 0, right: 0,
            child: SizedBox(
              height: 56,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: total,
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => _ctrl.animateToPage(i, duration: const Duration(milliseconds: 280), curve: Curves.easeInOut),
                  child: Container(
                    width: 54, height: 54,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: i == _current ? AppColors.orange : Colors.white.withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Opacity(opacity: i == _current ? 1.0 : 0.5, child: NetImage(url: widget.images[i])),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _NavBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44, height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }
}
