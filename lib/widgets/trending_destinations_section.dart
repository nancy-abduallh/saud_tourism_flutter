import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'sa_ui.dart';

class _Dest {
  final String name, subtitle, tag, image, slug, rating;
  const _Dest(this.name, this.subtitle, this.tag, this.image, this.slug, this.rating);
}

const _top = [
  _Dest('الرياض', 'عاصمة الفعاليات العالمية، حافة العالم، ومطل طويق الأسطوري',
      '24 تجربة وباقة فاخرة', '/images/tuwaiq-edge.jpg', 'riyadh', '4.9 ★'),
  _Dest('العلا', 'سحر مدائن صالح، وادي عشار، ومسرح مرايا وسط الصخور الشامخة',
      '18 باقة واستكشاف', '/images/alula.jpg', 'alula', '5.0 ★'),
];

const _bottom = [
  _Dest('البحر الأحمر وأمالا', 'جزر بكر عذراء، منتجعات شاطئية فائقة الفخامة ويخوت خاصة',
      '14 تجربة بحرية', '/images/red-sea.jpg', 'red-sea', '4.9 ★'),
  _Dest('عسير وأبها', 'أجواء ضبابية وقمم جبال السودة الخضراء وقرية رجال ألمع',
      '12 مساراً جبلياً', '/images/asir.jpg', 'asir', '4.8 ★'),
  _Dest('الدرعية التاريخية', 'مهد الدولة السعودية الأولى، حي الطريف التراثي ومطل البجيري الفاخر',
      '10 تجارب ثقافية', '/images/diriyah.jpg', 'diriyah', '4.9 ★'),
];

class TrendingDestinationsSection extends StatelessWidget {
  final ValueChanged<String> onOpen;
  const TrendingDestinationsSection({super.key, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.navy950,
      padding: const EdgeInsets.fromLTRB(16, 64, 16, 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(
            y: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.gold500.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.gold500.withValues(alpha: 0.4)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.local_fire_department, size: 14, color: AppColors.amber400),
                      SizedBox(width: 8),
                      Text('خيارات شائعة بين المسافرين',
                          style: TextStyle(
                              color: AppColors.gold300,
                              fontSize: 12,
                              fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'الوجهات الرائجة في المملكة',
                  style: TextStyle(
                    fontFamily: AppFonts.display,
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'استكشف أكثر الوجهات السعودية طلباً وإقبالاً لقضاء عطلات استثنائية تصنع أروع الذكريات.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 12,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () => onOpen(''),
                  child: const Text(
                    'عرض كافة الوجهات ←',
                    style: TextStyle(
                      color: AppColors.gold400,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          for (var i = 0; i < _top.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Reveal(
                y: 20,
                delay: Duration(milliseconds: 100 * i),
                child: _TrendingCard(
                  d: _top[i],
                  aspect: 16 / 8.5,
                  big: true,
                  onTap: () => onOpen(_top[i].slug),
                ),
              ),
            ),
          for (var i = 0; i < _bottom.length; i++)
            Padding(
              padding: EdgeInsets.only(bottom: i == _bottom.length - 1 ? 0 : 16),
              child: Reveal(
                y: 20,
                delay: Duration(milliseconds: 150 + 80 * i),
                child: _TrendingCard(
                  d: _bottom[i],
                  aspect: 16 / 7.5,
                  big: false,
                  onTap: () => onOpen(_bottom[i].slug),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final _Dest d;
  final double aspect;
  final bool big;
  final VoidCallback onTap;
  const _TrendingCard({
    required this.d,
    required this.aspect,
    required this.big,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      scale: 0.99,
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.navy900,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.gold400.withValues(alpha: 0.7), width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: big ? 0.5 : 0.35),
              blurRadius: big ? 25 : 18,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: AspectRatio(
          aspectRatio: aspect,
          child: Stack(
            fit: StackFit.expand,
            children: [
              SaImage(url: d.image),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      AppColors.navy950.withValues(alpha: 0.9),
                      AppColors.navy950.withValues(alpha: big ? 0.36 : 0.4),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Positioned(
                top: big ? 16 : 12,
                right: big ? 16 : 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.navy950.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('🇸🇦', style: TextStyle(fontSize: big ? 16 : 14)),
                      const SizedBox(width: 6),
                      Text(d.name,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: big ? 16 : 12,
                left: big ? 16 : 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.navy950.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.gold500.withValues(alpha: 0.3)),
                  ),
                  child: Text(d.rating,
                      style: const TextStyle(
                          color: AppColors.gold300,
                          fontSize: 12,
                          fontWeight: FontWeight.w900)),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.gold500.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(big ? 12 : 8),
                          border: Border.all(color: AppColors.gold500.withValues(alpha: 0.4)),
                        ),
                        child: Text(d.tag,
                            style: const TextStyle(
                                color: AppColors.gold300,
                                fontSize: 10,
                                fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        d.name,
                        style: TextStyle(
                          fontFamily: AppFonts.display,
                          color: Colors.white,
                          fontSize: big ? 20 : 18,
                          fontWeight: FontWeight.w900,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        d.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: big ? 0.8 : 0.75),
                          fontSize: 12,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}