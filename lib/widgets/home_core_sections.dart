import 'dart:async';
import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import 'cards.dart';
import 'sa_ui.dart';

// ───────────── Featured packages ─────────────
class FeaturedPackagesSection extends StatelessWidget {
  final List<TourismPackage> packages;
  final ValueChanged<TourismPackage> onOpen;
  final VoidCallback onViewAll;

  const FeaturedPackagesSection({
    super.key,
    required this.packages,
    required this.onOpen,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    if (packages.isEmpty) return const SizedBox.shrink();
    final w = MediaQuery.sizeOf(context).width;
    final cardW = math.min(w * 0.84, 320.0);
    final cardH = cardW / 1.6 + 226;

    return Container(
      color: AppColors.slate50,
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: SectionTitle(
              eyebrow: 'CURATED LUXURY PACKAGES',
              title: 'باقات وتجارب سياحية استثنائية',
              subtitle: 'رحلات مصممة بعناية لتلبي تطلعات النخبة في أرجاء المملكة',
            ),
          ),
          SnapCarousel(
            itemCount: packages.length,
            itemWidth: cardW,
            height: cardH,
            itemBuilder: (_, i) => Reveal(
              y: 50,
              delay: Duration(milliseconds: 100 * (i % 4)),
              child: PackageCardWidget(
                pkg: packages[i],
                margin: EdgeInsets.zero,
                onTap: () => onOpen(packages[i]),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 32, 16, 0),
            child: Reveal(
              child: GoldOutlineButton(
                label: 'عرض جميع الباقات',
                onLight: true,
                expand: true,
                onPressed: onViewAll,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────── VIP services ─────────────
class VipServicesSection extends StatelessWidget {
  final List<VipService> services;
  const VipServicesSection({super.key, required this.services});

  static IconData _icon(String k) {
    switch (k) {
      case 'plane':
        return Icons.flight;
      case 'ship':
        return Icons.directions_boat_outlined;
      case 'guide':
        return Icons.explore_outlined;
      case 'car':
        return Icons.directions_car_outlined;
      case 'spa':
        return Icons.spa_outlined;
      default:
        return Icons.room_service_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (services.isEmpty) return const SizedBox.shrink();
    final rows = <Widget>[];
    for (var i = 0; i < services.length; i += 2) {
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _card(services[i], i)),
              const SizedBox(width: 12),
              Expanded(
                child: i + 1 < services.length
                    ? _card(services[i + 1], i + 1)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
      if (i + 2 < services.length) rows.add(const SizedBox(height: 12));
    }

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 80, 16, 80),
      child: Column(
        children: [
          const SectionTitle(
            eyebrow: 'BESPOKE VIP TRAVEL SERVICES',
            title: 'خدمات سفر VIP حسب الطلب',
            subtitle: 'كل ما تحتاجه لرحلة بلا حدود، بخصوصية تامة وخدمة على مدار الساعة',
          ),
          ...rows,
        ],
      ),
    );
  }

  Widget _card(VipService s, int i) {
    return Reveal(
      y: 50,
      delay: Duration(milliseconds: 100 * (i % 4)),
      child: PressScale(
        scale: 0.95,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.gold400.withValues(alpha: 0.5)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 6,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.navy900,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gold400.withValues(alpha: 0.2),
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(_icon(s.icon), size: 24, color: AppColors.gold300),
              ),
              const SizedBox(height: 12),
              Text(
                s.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppFonts.display,
                  color: AppColors.navy900,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                s.description,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.navy900.withValues(alpha: 0.6),
                  fontSize: 11,
                  height: 1.625,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────── Testimonials ─────────────
class TestimonialsSection extends StatefulWidget {
  final List<Review> reviews;
  const TestimonialsSection({super.key, required this.reviews});

  @override
  State<TestimonialsSection> createState() => _TestimonialsSectionState();
}

class _TestimonialsSectionState extends State<TestimonialsSection> {
  int _i = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _restart();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _restart() {
    _timer?.cancel();
    if (widget.reviews.length < 2) return;
    _timer = Timer(const Duration(seconds: 6), () {
      if (mounted) _go(_i + 1);
    });
  }

  void _go(int i) {
    final n = widget.reviews.length;
    setState(() => _i = ((i % n) + n) % n);
    _restart();
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.reviews.length;
    if (n == 0) return const SizedBox.shrink();
    final r = widget.reviews[_i.clamp(0, n - 1)];

    return Container(
      decoration: const BoxDecoration(gradient: AppGradients.navy),
      child: Stack(
        children: [
          const Positioned.fill(child: DotPattern(opacity: 0.5)),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 80, 16, 80),
            child: Column(
              children: [
                const SectionTitle(
                  light: true,
                  eyebrow: 'GUEST IMPRESSIONS',
                  title: 'انطباعات ضيوفنا',
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onHorizontalDragEnd: (d) {
                    final v = d.primaryVelocity ?? 0;
                    if (v < -300) _go(_i + 1);
                    if (v > 300) _go(_i - 1);
                  },
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.topCenter,
                          children: [
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(32),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: AppColors.gold500.withValues(alpha: 0.4),
                                ),
                              ),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 500),
                                transitionBuilder: (child, anim) => FadeTransition(
                                  opacity: anim,
                                  child: SlideTransition(
                                    position: Tween<Offset>(
                                      begin: const Offset(0, 0.1),
                                      end: Offset.zero,
                                    ).animate(anim),
                                    child: child,
                                  ),
                                ),
                                child: Column(
                                  key: ValueKey(r.id),
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const SizedBox(height: 4),
                                    StarRating(rating: r.rating.toDouble(), size: 20),
                                    const SizedBox(height: 20),
                                    Text(
                                      r.comment,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white.withValues(alpha: 0.9),
                                        fontSize: 20,
                                        height: 1.8,
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    Text(
                                      r.name,
                                      style: const TextStyle(
                                        fontFamily: AppFonts.display,
                                        color: AppColors.gold300,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    if (r.location != null && r.location!.isNotEmpty)
                                      Text(
                                        r.location!,
                                        style: TextStyle(
                                          color: Colors.white.withValues(alpha: 0.5),
                                          fontSize: 14,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: -24,
                              child: Container(
                                width: 48,
                                height: 48,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: AppGradients.gold,
                                ),
                                child: const Icon(Icons.format_quote,
                                    size: 24, color: AppColors.navy950),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _glassArrow(Icons.chevron_right, () => _go(_i - 1)),
                          const SizedBox(width: 20),
                          Flexible(
                            child: Wrap(
                              alignment: WrapAlignment.center,
                              runSpacing: 6,
                              children: List.generate(n, (k) {
                                final active = k == _i;
                                return GestureDetector(
                                  onTap: () => _go(k),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin: const EdgeInsets.symmetric(horizontal: 4),
                                    width: active ? 32 : 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: active
                                          ? AppColors.gold400
                                          : Colors.white.withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),
                          const SizedBox(width: 20),
                          _glassArrow(Icons.chevron_left, () => _go(_i + 1)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _glassArrow(IconData icon, VoidCallback onTap) {
    return PressScale(
      scale: 0.9,
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.1),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        child: Icon(icon, size: 24, color: Colors.white, textDirection: TextDirection.ltr),
      ),
    );
  }
}