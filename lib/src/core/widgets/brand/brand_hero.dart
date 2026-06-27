import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../config/res/assets.gen.dart';
import '../../../config/res/config_imports.dart';

/// Signature Wasat immersive background: red hero gradient + soft drifting
/// blobs + concentric rings + an optional bottom scrim. Used on splash,
/// onboarding and auth heroes. [deep] gives the darker provider variant.
class BrandHeroBackground extends StatelessWidget {
  const BrandHeroBackground({
    super.key,
    this.child,
    this.showScrim = true,
    this.deep = false,
  });

  final Widget? child;
  final bool showScrim;
  final bool deep;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: deep
                ? const LinearGradient(
                    colors: [
                      Color(0xFFE2342E),
                      Color(0xFF991228),
                      Color(0xFF100F13),
                    ],
                    stops: [0.0, 0.42, 1.0],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  )
                : AppColors.heroGradient,
          ),
        ),
        _Blob(
          size: width * 0.7,
          top: -width * 0.16,
          start: -width * 0.14,
          colors: const [Color(0xFFFF8A66), Color(0x00FF5A4D)],
        ),
        _Blob(
          size: width * 0.58,
          top: width * 0.34,
          end: -width * 0.2,
          colors: const [Color(0xFFFF6F6A), Color(0x00E2342E)],
        ),
        _Blob(
          size: width * 0.48,
          bottom: width * 0.3,
          start: -width * 0.12,
          colors: const [Color(0x66FFD1C8), Color(0x00FFD1C8)],
        ),
        const _Rings(),
        if (showScrim)
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x2E0F0F13),
                  Color(0x000F0F13),
                  Color(0x9E0F0F13),
                  Color(0xDB0F0F13),
                ],
                stops: [0.0, 0.28, 0.84, 1.0],
              ),
            ),
          ),
        ?child,
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({
    required this.size,
    required this.colors,
    this.top,
    this.bottom,
    this.start,
    this.end,
  });

  final double size;
  final double? top;
  final double? bottom;
  final double? start;
  final double? end;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      top: top,
      bottom: bottom,
      start: start,
      end: end,
      child: ImageFiltered(
        imageFilter: ImageFilter.blur(sigmaX: 34, sigmaY: 34),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: colors),
          ),
        ),
      ),
    );
  }
}

/// Decorative concentric translucent rings in the top corner.
class _Rings extends StatelessWidget {
  const _Rings();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context).width * 0.8;
    return PositionedDirectional(
      top: -size * 0.3,
      end: -size * 0.3,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.white.withValues(alpha: 0.16),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.white.withValues(alpha: 0.06),
              spreadRadius: 30,
            ),
            BoxShadow(
              color: AppColors.white.withValues(alpha: 0.04),
              spreadRadius: 70,
            ),
          ],
        ),
      ),
    );
  }
}

/// Frosted glass card used on the hero screens.
class GlassCard extends StatelessWidget {
  const GlassCard({super.key, required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: padding ?? EdgeInsets.symmetric(horizontal: 20.w, vertical: 22.h),
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.22)),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Subtle faded brand backdrop for the auth screens — a light surface with
/// four long diagonal rounded rectangles: two descending from the top-end
/// corner and two rising from the bottom-start corner.
class AuthBackground extends StatelessWidget {
  const AuthBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: AppColors.white),
        // soft aurora glows — premium, shape-less depth
        _Blob(
          size: width * 0.95,
          top: -height * 0.16,
          end: -width * 0.32,
          colors: const [Color(0x40E2342E), Color(0x00E2342E)],
        ),
        _Blob(
          size: width * 0.7,
          top: height * 0.16,
          start: -width * 0.34,
          colors: const [Color(0x33FF6258), Color(0x00FF6258)],
        ),
        _Blob(
          size: width * 0.95,
          bottom: -height * 0.16,
          start: -width * 0.3,
          colors: const [Color(0x1A16161B), Color(0x0016161B)],
        ),
        child,
      ],
    );
  }
}

/// White rounded badge holding the brand logo (used in heroes).
class BrandLogoBadge extends StatelessWidget {
  const BrandLogoBadge({super.key, this.size});

  final double? size;

  @override
  Widget build(BuildContext context) {
    final s = size ?? 64.r;
    return Container(
      width: s,
      height: s,
      padding: EdgeInsets.all(s * 0.18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFFFFF), Color(0xFFFFE9E6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(s * 0.3),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.4),
            blurRadius: 26,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: AppAssets.svg.appSvg.appLogo.image(fit: BoxFit.contain),
    );
  }
}
