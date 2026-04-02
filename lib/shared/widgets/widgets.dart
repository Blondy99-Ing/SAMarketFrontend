import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_theme.dart';

// ── Badge ──────────────────────────────────────────────────────
class AppBadge extends StatelessWidget {
  final String label;
  final Color background;
  final Color foreground;

  const AppBadge({super.key, required this.label, required this.background, required this.foreground});

  factory AppBadge.orange(String label) => AppBadge(label: label, background: AppColors.orangeLight, foreground: AppColors.orangeDark);
  factory AppBadge.green(String label) => AppBadge(label: label, background: AppColors.greenSoft, foreground: const Color(0xFF079C5F));
  factory AppBadge.blue(String label) => AppBadge(label: label, background: AppColors.blueSoft, foreground: AppColors.blue);
  factory AppBadge.ghost(String label) => AppBadge(label: label, background: AppColors.border, foreground: AppColors.text2);
  factory AppBadge.dark(String label) => AppBadge(label: label, background: AppColors.dark, foreground: Colors.white);
  factory AppBadge.solidOrange(String label) => AppBadge(label: label, background: AppColors.orange, foreground: Colors.white);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(999)),
      child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: foreground)),
    );
  }
}

// ── Verified / Premium badges ──────────────────────────────────
class VerifiedBadge extends StatelessWidget {
  const VerifiedBadge({super.key});
  @override
  Widget build(BuildContext context) => AppBadge.blue('✓ Vérifié');
}

class PremiumBadge extends StatelessWidget {
  const PremiumBadge({super.key});
  @override
  Widget build(BuildContext context) => AppBadge.orange('⭐ Premium');
}

// ── Stars ──────────────────────────────────────────────────────
class StarRating extends StatelessWidget {
  final double rating;
  final int? count;
  final double size;

  const StarRating({super.key, required this.rating, this.count, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (i) => Icon(
          i < rating.floor() ? Icons.star_rounded
              : (i < rating ? Icons.star_half_rounded : Icons.star_outline_rounded),
          size: size, color: AppColors.orange,
        )),
        if (count != null) ...[
          const SizedBox(width: 4),
          Text('$rating ($count)', style: TextStyle(fontSize: size - 2, color: AppColors.muted, fontWeight: FontWeight.w600)),
        ],
      ],
    );
  }
}

// ── Avatar ─────────────────────────────────────────────────────
class AvatarWidget extends StatelessWidget {
  final String initials;
  final double size;
  final Color? bg;

  const AvatarWidget({super.key, required this.initials, this.size = 40, this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: bg ?? AppColors.orange,
        borderRadius: BorderRadius.circular(size / 3),
      ),
      alignment: Alignment.center,
      child: Text(initials,
        style: TextStyle(fontSize: size * 0.35, fontWeight: FontWeight.w800, color: Colors.white)),
    );
  }
}

// ── Section header ─────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({super.key, required this.title, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        if (actionLabel != null)
          GestureDetector(
            onTap: onAction,
            child: Text(actionLabel!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.orange)),
          ),
      ],
    );
  }
}

// ── App Card ───────────────────────────────────────────────────
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final VoidCallback? onTap;
  final Color? color;

  const AppCard({super.key, required this.child, this.padding, this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color ?? AppColors.panel,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: padding ?? const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border2),
          ),
          child: child,
        ),
      ),
    );
  }
}

// ── Network image with shimmer ─────────────────────────────────
class NetImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const NetImage({super.key, required this.url, this.width, this.height, this.fit = BoxFit.cover, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    Widget img = CachedNetworkImage(
      imageUrl: url,
      width: width, height: height, fit: fit,
      placeholder: (_, __) => Container(color: AppColors.bg2),
      errorWidget: (_, __, ___) => Container(color: AppColors.bg2, child: const Icon(Icons.image_outlined, color: AppColors.muted2)),
    );
    if (borderRadius != null) {
      img = ClipRRect(borderRadius: borderRadius!, child: img);
    }
    return img;
  }
}

// ── Primary button ─────────────────────────────────────────────
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool fullWidth;
  final double height;

  const PrimaryButton({super.key, required this.label, this.onTap, this.icon, this.fullWidth = true, this.height = 52});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: height,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Row(
          mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[Icon(icon, size: 18), const SizedBox(width: 8)],
            Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

// ── Outline button ─────────────────────────────────────────────
class OutlineButton2 extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;

  const OutlineButton2({super.key, required this.label, this.onTap, this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, height: 52,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.text,
          side: const BorderSide(color: AppColors.border, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[Icon(icon, size: 18, color: AppColors.muted), const SizedBox(width: 8)],
            Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

// ── Input field ────────────────────────────────────────────────
class AppInput extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final bool obscure;
  final TextInputType? keyboardType;
  final Widget? suffix;
  final String? Function(String?)? validator;
  final int maxLines;

  const AppInput({
    super.key, required this.label, this.hint, this.controller,
    this.obscure = false, this.keyboardType, this.suffix, this.validator, this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text2)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          validator: validator,
          maxLines: maxLines,
          style: const TextStyle(fontSize: 15, color: AppColors.text),
          decoration: InputDecoration(
            hintText: hint, suffixIcon: suffix != null ? Padding(padding: const EdgeInsets.only(right: 8), child: suffix) : null,
            suffixIconConstraints: const BoxConstraints(maxHeight: 48),
          ),
        ),
      ],
    );
  }
}

// ── Chip filter ────────────────────────────────────────────────
class ChipFilter extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const ChipFilter({super.key, required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.dark : AppColors.panel,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: active ? AppColors.dark : AppColors.border, width: 1.5),
        ),
        child: Text(label,
          style: TextStyle(
            fontSize: 13, fontWeight: FontWeight.w600,
            color: active ? Colors.white : AppColors.text2,
          ),
        ),
      ),
    );
  }
}
