import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_data.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onDone;
  const OnboardingScreen({super.key, required this.onDone});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _ctrl = PageController();
  int _page = 0;

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final slides = onboardingSlides;
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: Column(
          children: [
            // Skip
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: widget.onDone,
                child: const Text('Passer', style: TextStyle(color: Colors.white60, fontSize: 14)),
              ),
            ).animate().fadeIn(delay: 400.ms),

            // Pages
            Expanded(
              child: PageView.builder(
                controller: _ctrl,
                itemCount: slides.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (_, i) => _OnboardingPage(slide: slides[i], active: i == _page),
              ),
            ),

            // Indicator + CTA
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 0, 32, 40),
              child: Column(
                children: [
                  SmoothPageIndicator(
                    controller: _ctrl,
                    count: slides.length,
                    effect: ExpandingDotsEffect(
                      dotColor: Colors.white30,
                      activeDotColor: AppColors.orange,
                      dotHeight: 8, dotWidth: 8, expansionFactor: 3,
                    ),
                  ),
                  const SizedBox(height: 32),
                  GestureDetector(
                    onTap: () {
                      if (_page < slides.length - 1) {
                        _ctrl.nextPage(duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
                      } else {
                        widget.onDone();
                      }
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: double.infinity, height: 56,
                      decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(16)),
                      alignment: Alignment.center,
                      child: Text(
                        _page < slides.length - 1 ? 'Suivant' : 'Commencer',
                        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.3, end: 0, delay: 200.ms, duration: 500.ms, curve: Curves.easeOut).fadeIn(delay: 200.ms),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final dynamic slide;
  final bool active;

  const _OnboardingPage({required this.slide, required this.active});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon circle
          AnimatedScale(
            scale: active ? 1.0 : 0.8,
            duration: const Duration(milliseconds: 400),
            curve: Curves.elasticOut,
            child: Container(
              width: 120, height: 120,
              decoration: BoxDecoration(
                color: AppColors.orange.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.orange.withOpacity(0.3), width: 2),
              ),
              child: Center(child: Text(slide.icon, style: const TextStyle(fontSize: 52))),
            ),
          ).animate(target: active ? 1 : 0)
            .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), duration: 500.ms, curve: Curves.elasticOut),

          const SizedBox(height: 40),

          Text(
            slide.title,
            textAlign: TextAlign.center,
            style: GoogleFonts.dmSans(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white, height: 1.25),
          ).animate(target: active ? 1 : 0)
            .fadeIn(duration: 400.ms, delay: 100.ms)
            .slideY(begin: 0.2, end: 0, duration: 400.ms, delay: 100.ms),

          const SizedBox(height: 16),

          Text(
            slide.text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, color: Colors.white60, height: 1.6),
          ).animate(target: active ? 1 : 0)
            .fadeIn(duration: 400.ms, delay: 200.ms)
            .slideY(begin: 0.2, end: 0, duration: 400.ms, delay: 200.ms),
        ],
      ),
    );
  }
}
