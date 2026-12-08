import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'sa_ui.dart';

class _Stay {
  final String name, city, region, rating, ratingLabel, reviews, price, image, badge, highlights;
  const _Stay(this.name, this.city, this.region, this.rating, this.ratingLabel,
      this.reviews, this.price, this.image, this.badge, this.highlights);

  factory _Stay.fromMap(Map<String, dynamic> m) {
    String s(String k) => m[k]?.toString() ?? '';
    return _Stay(s('name'), s('city'), s('region'), s('rating'), s('ratingLabel'),
        s('reviewsCount'), s('price'), s('image'), s('badge'), s('highlights'));
  }
}

const _defaults = [
  _Stay('منتجع فلل الحجر الصخرية الخاصة', 'العلا', 'منطقة المدينة المنورة', '9.9',
      'استثنائي', '412 تقييم', '3,850 ر.س / الليلة', '/images/alula.jpg',
      'الأعلى تقييماً', 'مسبح صخري خاص • إطلالة على الجبال • كونسيرج 24/7'),
  _Stay('فيلا أمالا الملكية العائمة على البحر', 'البحر الأحمر', 'منطقة تبوك', '9.8',
      'خيالي', '328 تقييم', '4,500 ر.س / الليلة', '/images/red-sea.jpg',
      'فخامة شاطئية', 'مدخل خاص للشاطئ • طاهٍ خاص • يخت مع الباقة'),
  _Stay('شاليه السحاب البانورامي بين الغيوم', 'السودة - أبها', 'منطقة عسير', '9.7',
      'ممتاز جداً', '265 تقييم', '2,200 ر.س / الليلة', '/images/asir.jpg',
      'طبيعة ساحرة', 'إطلالة حافة الجبل • مدفأة حطب تراثية • أجواء معتدلة'),
  _Stay('نزل البجيري التراثي الفاخر', 'الدرعية', 'منطقة الرياض', '9.9',
      'استثنائي', '380 تقييم', '2,600 ر.س / الليلة', '/images/diriyah.jpg',
      'أصالة وتاريخ', 'طراز نجدي أصيل • مطل على وادي حنيفة • ضيافة ملكية'),
];

class PopularStaysSection extends StatelessWidget {
  final List<Map<String, dynamic>> stays;
  final VoidCallback onExplore;
  const PopularStaysSection({super.key, required this.stays, required this.onExplore});

  @override
  Widget build(BuildContext context) {
    final list = stays.isEmpty ? _defaults : stays.map(_Stay.fromMap).toList();
    final w = MediaQuery.sizeOf(context).width;
    final cardW = math.min(w * 0.82, 310.0);
    final cardH = cardW / 1.6 + 238;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.slate200)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Reveal(
              y: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.gold50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.gold500.withValues(alpha: 0.3)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star, size: 13, color: AppColors.gold600),
                        SizedBox(width: 8),
                        Text('تجارب حازت على ثقة ضيوفنا',
                            style: TextStyle(
                                color: AppColors.navy950,
                                fontSize: 12,
                                fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'بيوت وملاذات يفضلها الضيوف',
                    style: TextStyle(
                      fontFamily: AppFonts.display,
                      color: AppColors.navy950,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'أماكن إقامة استثنائية حصدت أعلى تقييمات الرضا لرواد الفخامة والباحثين عن أرقى تجارب الضيافة السعودية.',
                    style: TextStyle(color: AppColors.slate600, fontSize: 12, height: 1.6),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: onExplore,
                    child: const Text(
                      'استعراض كافة الإقامات ←',
                      style: TextStyle(
                        color: AppColors.gold700,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          SnapCarousel(
            itemCount: list.length,
            itemWidth: cardW,
            height: cardH,
            itemBuilder: (_, i) => Reveal(
              y: 20,
              delay: Duration(milliseconds: 100 * i),
              child: _StayCard(stay: list[i], onTap: onExplore),
            ),
          ),
        ],
      ),
    );
  }
}

class _StayCard extends StatelessWidget {
  final _Stay stay;
  final VoidCallback onTap;
  const _StayCard({required this.stay, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      scale: 0.98,
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.gold400.withValues(alpha: 0.7), width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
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
                  SaImage(url: stay.image),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.48),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.navy950.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.auto_awesome, size: 11, color: AppColors.gold400),
                          const SizedBox(width: 6),
                          Text(stay.badge,
                              style: const TextStyle(
                                  color: AppColors.gold300,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.navy950.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.place, size: 11, color: AppColors.gold400),
                          const SizedBox(width: 4),
                          Text(stay.city,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 24,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: AppGradients.gold,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(stay.rating,
                            style: const TextStyle(
                                color: AppColors.navy950,
                                fontSize: 11,
                                fontWeight: FontWeight.w900)),
                      ),
                      const SizedBox(width: 8),
                      Text(stay.ratingLabel,
                          style: const TextStyle(
                              color: AppColors.navy950,
                              fontSize: 12,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text('• ${stay.reviews}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: AppColors.slate500, fontSize: 11)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(stay.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppFonts.display,
                        color: AppColors.navy950,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      )),
                  const SizedBox(height: 4),
                  Text(stay.region,
                      style: const TextStyle(color: AppColors.slate500, fontSize: 12)),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.slate50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.slate200.withValues(alpha: 0.8)),
                    ),
                    child: Text(stay.highlights,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: AppColors.slate700, fontSize: 11)),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.only(top: 12),
                    decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: AppColors.slate100)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('السعر ابتداءً من',
                                  style: TextStyle(color: AppColors.slate400, fontSize: 10)),
                              Text(stay.price,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontFamily: AppFonts.display,
                                    color: AppColors.navy950,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                  )),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('عرض الإقامة ←',
                            style: TextStyle(
                                color: AppColors.gold700,
                                fontSize: 12,
                                fontWeight: FontWeight.w700)),
                      ],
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