import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import 'sa_ui.dart';

class DestinationCardWidget extends StatelessWidget {
  final Destination destination;
  final VoidCallback onTap;
  final double? width;

  const DestinationCardWidget({
    super.key,
    required this.destination,
    required this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final imgUrl = ApiService.resolveImageUrl(destination.image);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: width ?? 220,
        height: 260,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.navy800,
          border: Border.all(
            color: AppColors.gold500.withValues(alpha: 0.35),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (imgUrl.isNotEmpty)
              Image.network(
                imgUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    Container(color: AppColors.navy900),
              ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.navy950.withValues(alpha: 0.92),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.gold500.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'وجهة ملكية',
                      style: TextStyle(
                        color: AppColors.navy950,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    destination.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    destination.tagline,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PackageCardWidget extends StatelessWidget {
  final TourismPackage pkg;
  final VoidCallback onTap;
  final EdgeInsetsGeometry margin;

  const PackageCardWidget({
    super.key,
    required this.pkg,
    required this.onTap,
    this.margin = const EdgeInsets.only(bottom: 16),
  });

  static const Map<String, String> _labels = {
    'LUXURY': 'فاخر',
    'VIP': 'كبار الشخصيات',
    'UMRAH': 'عمرة ملكية',
    'DESERT': 'تخييم فاخر',
    'WELLNESS': 'سياحة علاجية واستشفاء',
  };

  static String formatPrice(num n) {
    final s = n.round().toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (m) => ',',
        );
    return '$s ر.س';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: PressScale(
        scale: 0.985,
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.gold400.withValues(alpha: 0.8), width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 15,
                spreadRadius: -3,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 16 / 10,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    SaImage(url: pkg.coverImage),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            AppColors.navy950.withValues(alpha: 0.85),
                            Colors.transparent,
                            AppColors.navy950.withValues(alpha: 0.2),
                          ],
                          stops: const [0, 0.5, 1],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppGradients.gold,
                          boxShadow: AppShadows.gold,
                        ),
                        child: const Icon(Icons.workspace_premium,
                            size: 22, color: AppColors.navy950),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.navy950.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _labels[pkg.category.toUpperCase()] ?? 'باقة فاخرة',
                          style: const TextStyle(
                            color: AppColors.gold300,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      right: 12,
                      bottom: 12,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.4),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.schedule, size: 13, color: Colors.white),
                                const SizedBox(width: 6),
                                Text('${pkg.days} أيام / ${pkg.nights} ليالٍ',
                                    style: const TextStyle(color: Colors.white, fontSize: 12)),
                              ],
                            ),
                          ),
                          if (pkg.destinationName != null)
                            Flexible(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.place, size: 13, color: Colors.white),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      pkg.destinationName!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(color: Colors.white, fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pkg.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppFonts.display,
                        color: AppColors.navy900,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        height: 1.375,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      pkg.summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.navy900.withValues(alpha: 0.65),
                        fontSize: 12,
                        height: 1.625,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.only(top: 12),
                      decoration: const BoxDecoration(
                        border: Border(top: BorderSide(color: AppColors.slate100)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('ابتداءً من',
                                      style: TextStyle(
                                        color: AppColors.navy900.withValues(alpha: 0.5),
                                        fontSize: 10,
                                      )),
                                  Text(
                                    formatPrice(pkg.priceSar),
                                    style: const TextStyle(
                                      fontFamily: AppFonts.display,
                                      color: AppColors.navy900,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                              StarRating(rating: pkg.rating, size: 14),
                            ],
                          ),
                          const SizedBox(height: 12),
                          GoldButton(
                            label: 'احجز الآن',
                            expand: true,
                            fontSize: 12,
                            weight: FontWeight.w900,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            onPressed: onTap,
                          ),
                        ],
                      ),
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