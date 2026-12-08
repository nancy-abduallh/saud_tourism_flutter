import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class BookingValuePropsSection extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  const BookingValuePropsSection({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final defaults = [
      {
        'title': 'تأكيد فوري وإلغاء مرن',
        'description': 'حجز فوري ومؤكد مع مرونة كاملة لتعديل المواعيد.',
        'badge': 'مضمون 100%',
      },
      {
        'title': 'كونسيرج VIP متاح 24/7',
        'description': 'مساعد كونسيرج يرافقك لتلبية رغباتك على مدار الساعة.',
        'badge': 'خدمة VIP',
      },
      {
        'title': '13 فرعاً حول المملكة',
        'description': 'تواجد ميداني رسمي بفروعنا في كافة وجهات المملكة.',
        'badge': '13 فرعاً',
      },
      {
        'title': 'تجارب سياحية حصرية',
        'description': 'باقات فاخرة للفلل واليخوت الخاصة وطائرات VIP.',
        'badge': 'حصري وفخم',
      },
    ];
    final list = items.isNotEmpty ? items : defaults;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: list.length.clamp(0, 4),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.32,
        ),
        itemBuilder: (_, idx) {
          final item = list[idx];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppColors.gold400.withValues(alpha: 0.45),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.gold500.withValues(alpha: 0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 3.5,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFF3D37A), Color(0xFFC9A24B)],
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(11),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: AppColors.gold500.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.verified_user_outlined,
                                size: 16,
                                color: AppColors.gold600,
                              ),
                            ),
                            if (item['badge'] != null)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFEF9E7),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppColors.gold400
                                        .withValues(alpha: 0.5),
                                  ),
                                ),
                                child: Text(
                                  item['badge'].toString(),
                                  style: const TextStyle(
                                    color: AppColors.gold700,
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item['title']?.toString() ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.navy950,
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Expanded(
                          child: Text(
                            item['description']?.toString() ?? '',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 10,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class StayTypesSection extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final VoidCallback onExplore;
  const StayTypesSection({
    super.key,
    required this.items,
    required this.onExplore,
  });

  @override
  Widget build(BuildContext context) {
    final defaults = [
      {
        'title': 'فلل وشاليهات خاصة',
        'subtitle': 'مسابح خاصة وإطلالات بانورامية خلابة',
        'image': '/images/pkg-2.jpg',
        'badge': 'خصوصية VIP مطلقة',
      },
      {
        'title': 'مخيمات ملكية وسفاري',
        'subtitle': 'خيام فندقية 5 نجوم تحت أضواء النجوم',
        'image': '/images/tuwaiq-safari.jpg',
        'badge': 'تخييم فاخر',
      },
      {
        'title': 'أجنحة فندقية 5 نجوم',
        'subtitle': 'أرقى سلاسل الضيافة العالمية بالمملكة',
        'image': '/images/pkg-1.jpg',
        'badge': 'خدمة كبار الشخصيات',
      },
      {
        'title': 'نزل ريفية وتراثية أصيلة',
        'subtitle': 'عيش عبق التاريخ في الدرعية ورجال ألمع',
        'image': '/images/diriyah.jpg',
        'badge': 'أصالة سعودية',
      },
    ];
    final list = items.isNotEmpty ? items : defaults;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 22),
      margin: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'تنوع الإقامة والتجارب',
                  style: TextStyle(
                    color: AppColors.gold700,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'ابحث حسب نوع مكان الإقامة والتجربة',
                  style: TextStyle(
                    color: AppColors.navy950,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 195,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: list.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, idx) {
                final item = list[idx];
                final imgUrl =
                    ApiService.resolveImageUrl(item['image']?.toString());
                return InkWell(
                  onTap: onExplore,
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    width: 210,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: AppColors.navy900,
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
                                AppColors.navy950.withValues(alpha: 0.9),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (item['badge'] != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.gold500,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    item['badge'].toString(),
                                    style: const TextStyle(
                                      color: AppColors.navy950,
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 6),
                              Text(
                                item['title']?.toString() ?? '',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                item['subtitle']?.toString() ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.8),
                                  fontSize: 10.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MarqueeStrip extends StatefulWidget {
  final List<String> items;
  const MarqueeStrip({super.key, required this.items});

  @override
  State<MarqueeStrip> createState() => _MarqueeStripState();
}

class _MarqueeStripState extends State<MarqueeStrip> {
  final ScrollController _ctrl = ScrollController();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 40), (_) {
      if (!_ctrl.hasClients) return;
      final max = _ctrl.position.maxScrollExtent;
      if (max <= 0) return;
      final next = _ctrl.offset + 1.2;
      if (next >= max) {
        _ctrl.jumpTo(0);
      } else {
        _ctrl.jumpTo(next);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repeated = [...widget.items, ...widget.items];
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.navy950,
        border: Border.symmetric(
          horizontal: BorderSide(
            color: AppColors.gold500.withValues(alpha: 0.3),
          ),
        ),
      ),
      height: 42,
      child: ListView.separated(
        controller: _ctrl,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        itemCount: repeated.length,
        separatorBuilder: (_, _) => const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text('✦', style: TextStyle(color: AppColors.gold400)),
        ),
        itemBuilder: (_, idx) => Center(
          child: Text(
            repeated[idx],
            style: const TextStyle(
              color: AppColors.gold300,
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}

class VipClubBannerSection extends StatelessWidget {
  final Map<String, dynamic> config;
  final VoidCallback onJoinClub;

  const VipClubBannerSection({
    super.key,
    required this.config,
    required this.onJoinClub,
  });

  @override
  Widget build(BuildContext context) {
    final title = config['title']?.toString().isNotEmpty == true
        ? config['title'].toString()
        : 'انضم لنادي SA السياحي واستمتع بخصومات تصل إلى 40% - 50%';
    final subtitle = config['subtitle']?.toString().isNotEmpty == true
        ? config['subtitle'].toString()
        : 'عضوية بقيمة 100 ر.س للشخص الواحد تمنحك خصومات على كافة حجوزاتك وترقية مجانية للفلل والأجنحة.';

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 18, 16, 6),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F1E42), Color(0xFF060D1F)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.gold500.withValues(alpha: 0.45),
          width: 1.4,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.workspace_premium,
                  color: AppColors.gold400, size: 22),
              SizedBox(width: 8),
              Text(
                'برنامج الولاء والامتيازات الحصرية',
                style: TextStyle(
                  color: AppColors.gold300,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w900,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: onJoinClub,
            child: const Text('اشترك الآن بـ 100 ر.س'),
          ),
        ],
      ),
    );
  }
}

class PaymentPartnersSection extends StatefulWidget {
  const PaymentPartnersSection({super.key});

  @override
  State<PaymentPartnersSection> createState() => _PaymentPartnersSectionState();
}

class _PaymentPartnersSectionState extends State<PaymentPartnersSection> {
  double _amount = 10000;

  @override
  Widget build(BuildContext context) {
    final perInstallment = (_amount / 4).round();
    final presets = const [
      {'title': 'عضوية النادي', 'sub': 'سعر الفرد', 'val': 100.0},
      {'title': 'باقة العلا VIP', 'sub': 'الأكثر طلباً', 'val': 7200.0},
      {'title': 'سياحة علاجية', 'sub': 'زراعة / تجميل', 'val': 10000.0},
      {'title': 'باقة ملكية', 'sub': 'كبار الشخصيات', 'val': 20000.0},
    ];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        children: [
          RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              style: TextStyle(
                color: AppColors.navy950,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
              children: [
                TextSpan(text: 'شركاء النجاح وبوابات '),
                TextSpan(
                  text: 'الدفع والتقسيط المعتمدة',
                  style: TextStyle(color: AppColors.gold600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'سافر واحجز تجاربك الفاخرة أو برامجك العلاجية بكل مرونة؛ ادفع فوراً أو قسّم المبلغ على 4 دفعات شهرية بدون فوائد أو رسوم إضافية.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF475569), fontSize: 12),
          ),
          const SizedBox(height: 16),
          _bnplCard(
            brand: 'تمارا',
            en: 'TAMARA',
            badge: '4 دفعات • 0% فوائد',
            subtitle: 'قسّمها على 4 دفعات شهرية بدون فوائد',
            desc:
                'ادفع ربع المبلغ اليوم والباقي على 3 أشهر متتالية بدون أي فوائد أو رسوم تأخير خفية، متوافق تماماً مع الضوابط الشرعية.',
            bullets: const [
              'بدون فوائد أو رسوم 0%',
              'متوافق مع الشريعة الإسلامية',
              'موافقة فورية برقم الجوال',
            ],
            bannerColors: const [Color(0xFFFDE68A), Color(0xFFBFDBFE), Color(0xFFFBCFE8)],
            accentColor: AppColors.gold500,
          ),
          _bnplCard(
            brand: 'تابي',
            en: 'TABBY',
            badge: '4 دفعات • بدون رسوم',
            subtitle: 'اشترِ الآن وادفع لاحقاً على 4 دفعات ميسّرة',
            desc:
                'احجز رحلتك أو باقتك العلاجية فوراً وقسّط التكلفة على 4 دفعات شهرية متساوية باستخدام بطاقة مدى أو البطاقة الائتمانية.',
            bullets: const [
              'تقسيط على 4 دفعات شهرية',
              'بدون فوائد إضافية',
              'مرونة سداد عبر تطبيق تابي',
            ],
            bannerColors: const [Color(0xFF34D399), Color(0xFF6EE7B7)],
            accentColor: AppColors.success,
          ),
          _bnplCard(
            brand: 'MISpay',
            en: 'MISPAY',
            badge: 'دفعات شهرية ميسرة 0%',
            subtitle: 'حلول تقسيط مرنة ومعتمدة من ساما',
            desc:
                'استمتع بخدمات السفر والعلاج بمرونة مالية تامة عبر بوابة MISpay المرخصة من البنك المركزي السعودي.',
            bullets: const [
              'مرخص من البنك المركزي السعودي',
              'بدون فوائد أو رسوم خفية',
              'اعتماد إلكتروني فوري',
            ],
            bannerColors: const [Color(0xFF7C3AED), Color(0xFF5B21B6)],
            accentColor: const Color(0xFF7C3AED),
            darkLogoText: true,
          ),
          // 4-installment Interactive Calculator
          Container(
            margin: const EdgeInsets.only(top: 6, bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: AppColors.gold400.withValues(alpha: 0.45)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'حاسبة التقسيط الميسّر (4 دفعات)',
                            style: TextStyle(
                              color: AppColors.navy950,
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            'بدون فوائد عبر تمارا أو تابي أو MISpay',
                            style: TextStyle(
                                color: Color(0xFF64748B), fontSize: 10.5),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.navy950,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          const Text('الإجمالي',
                              style: TextStyle(
                                  color: AppColors.textMuted, fontSize: 9)),
                          Text(
                            '${_amount.round()} ر.س',
                            style: const TextStyle(
                              color: AppColors.gold300,
                              fontSize: 13,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: presets.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 2.2,
                  ),
                  itemBuilder: (_, idx) {
                    final p = presets[idx];
                    final val = p['val'] as double;
                    final active = (_amount - val).abs() < 1;
                    return InkWell(
                      onTap: () => setState(() => _amount = val),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: active
                              ? const LinearGradient(
                                  colors: [Color(0xFFF3D37A), Color(0xFFC9A24B)],
                                )
                              : null,
                          color: active ? null : const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: active
                                ? AppColors.gold500
                                : const Color(0xFFE2E8F0),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p['sub'] as String,
                              style: TextStyle(
                                color: active
                                    ? AppColors.navy900
                                    : const Color(0xFF64748B),
                                fontSize: 9,
                              ),
                            ),
                            Text(
                              '${p['title']} • ${val.round()} ر.س',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.navy950,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('حرّك لاختيار أي مبلغ آخر:',
                        style: TextStyle(
                            color: Color(0xFF64748B), fontSize: 11)),
                    Text(
                      'كل دفعة: $perInstallment ر.س',
                      style: const TextStyle(
                        color: AppColors.navy950,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _amount,
                  min: 100,
                  max: 25000,
                  activeColor: AppColors.gold500,
                  onChanged: (v) => setState(() => _amount = v),
                ),
              ],
            ),
          ),
          // Dark Navy Moyasar Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.navy950,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                  color: AppColors.gold500.withValues(alpha: 0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: AppColors.success.withValues(alpha: 0.4)),
                  ),
                  child: const Text(
                    '🔒 بوابة الدفع الفوري الموثقة • Moyasar',
                    style: TextStyle(
                      color: Color(0xFF6EE7B7),
                      fontSize: 10.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'الدفع الفوري بالبطاقات والمحافظ الذكية',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'معالجة فورية ومشفرة لجميع المدفوعات الإلكترونية عبر بوابة ميسر (Moyasar) المرخصة من البنك المركزي السعودي (SAMA).',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11.5,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.75,
                  children: const [
                    _PaymentLogoTile(title: 'mada مدى', sub: 'بطاقات البنوك السعودية'),
                    _PaymentLogoTile(title: 'Apple Pay', sub: 'دفع سريع بلمسة واحدة'),
                    _PaymentLogoTile(title: 'VISA', sub: 'ائتمانية وخصم مباشر'),
                    _PaymentLogoTile(title: 'Mastercard', sub: 'قبول عالمي فوري'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bnplCard({
    required String brand,
    required String en,
    required String badge,
    required String subtitle,
    required String desc,
    required List<String> bullets,
    required List<Color> bannerColors,
    required Color accentColor,
    bool darkLogoText = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accentColor.withValues(alpha: 0.55), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 76,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: bannerColors),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              brand,
              style: TextStyle(
                color: darkLogoText ? Colors.white : AppColors.navy950,
                fontSize: 28,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$brand  $en',
                style: const TextStyle(
                  color: AppColors.navy950,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    color: accentColor == AppColors.gold500
                        ? AppColors.gold700
                        : accentColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: AppColors.gold700,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            desc,
            style: const TextStyle(
              color: Color(0xFF475569),
              fontSize: 11.5,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          ...bullets.map(
            (b) => Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_outline,
                      size: 14, color: AppColors.success),
                  const SizedBox(width: 6),
                  Text(
                    b,
                    style: const TextStyle(
                      color: AppColors.navy950,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentLogoTile extends StatelessWidget {
  final String title;
  final String sub;
  const _PaymentLogoTile({required this.title, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.navy900,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.navy950,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 9.5),
          ),
        ],
      ),
    );
  }
}

class WhyAndHowSection extends StatelessWidget {
  const WhyAndHowSection({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = const [
      {'title': 'اختر وجهتك', 'desc': 'تصفح الباقات أو أخبرنا بحلمك.', 'icon': Icons.explore_outlined},
      {'title': 'صمّم رحلتك', 'desc': 'يخصص الكونسيرج كل تفصيل وفق ذوقك.', 'icon': Icons.auto_awesome},
      {'title': 'أكّد حجزك', 'desc': 'حجز آمن مع إلغاء مرن وضمان أفضل سعر.', 'icon': Icons.event_available},
      {'title': 'عِش التجربة', 'desc': 'نرافقك خطوة بخطوة حتى آخر لحظة.', 'icon': Icons.flight_takeoff},
    ];
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
      child: Column(
        children: [
          const Text(
            'رحلتك الفاخرة في أربع خطوات',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.navy950,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: 48, child: Divider(color: AppColors.gold400)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text('◆', style: TextStyle(color: AppColors.gold500)),
              ),
              SizedBox(width: 48, child: Divider(color: AppColors.gold400)),
            ],
          ),
          const SizedBox(height: 14),
          ...steps.asMap().entries.map(
                (e) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: AppColors.gold400.withValues(alpha: 0.45),
                    ),
                  ),
                  child: Row(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppColors.navy950,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              e.value['icon'] as IconData,
                              color: AppColors.gold400,
                              size: 22,
                            ),
                          ),
                          Positioned(
                            top: -5,
                            right: -5,
                            child: CircleAvatar(
                              radius: 10,
                              backgroundColor: AppColors.gold500,
                              child: Text(
                                '${e.key + 1}',
                                style: const TextStyle(
                                  color: AppColors.navy950,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              e.value['title'] as String,
                              style: const TextStyle(
                                color: AppColors.navy950,
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              e.value['desc'] as String,
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF9E7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'الخطوة ${e.key + 1}',
                          style: const TextStyle(
                            color: AppColors.navy950,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class WebFooterSection extends StatelessWidget {
  final List<Branch> branches;
  final VoidCallback onOpenClub;
  final VoidCallback onOpenContact;
  final VoidCallback onOpenPolicies;
  final VoidCallback onOpenLive;

  const WebFooterSection({
    super.key,
    required this.branches,
    required this.onOpenClub,
    required this.onOpenContact,
    required this.onOpenPolicies,
    required this.onOpenLive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 28),
      decoration: BoxDecoration(
        color: AppColors.navy900,
        border: Border(
          top: BorderSide(color: AppColors.gold500.withValues(alpha: 0.35)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SA للسياحة — منصة السياحة الفاخرة في المملكة',
            style: TextStyle(
              color: AppColors.gold300,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _linkChip('نادي SA السياحي VIP', onOpenClub),
              _linkChip('حفل التدشين والبث المباشر', onOpenLive),
              _linkChip('تواصل معنا', onOpenContact),
              _linkChip('الشروط والخصوصية', onOpenPolicies),
            ],
          ),
          if (branches.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(
              'فروعنا المعتمدة: ${branches.length} فرعاً في أرجاء المملكة العربية السعودية',
              style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
            ),
          ],
          const SizedBox(height: 12),
          Text(
            '© ${DateTime.now().year} SA للسياحة. جميع الحقوق محفوظة.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.55),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _linkChip(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.navy800,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.gold500.withValues(alpha: 0.35)),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}


class ExploreCitiesSection extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final VoidCallback onExplore;

  const ExploreCitiesSection({
    super.key,
    required this.items,
    required this.onExplore,
  });

  @override
  Widget build(BuildContext context) {
    final defaults = [
      {'name': 'الرياض', 'subtitle': 'العاصمة والدرعية وحافة العالم', 'image': '/images/diriyah.jpg'},
      {'name': 'العلا', 'subtitle': 'مدائن صالح والمنتجعات الصخرية', 'image': '/images/alula.jpg'},
      {'name': 'البحر الأحمر', 'subtitle': 'جزر بكر وفلل فوق الماء', 'image': '/images/red-sea.jpg'},
      {'name': 'عسير وأبها', 'subtitle': 'قمم السحاب والقرى التراثية', 'image': '/images/asir.jpg'},
    ];
    final list = items.isNotEmpty ? items : defaults;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF9E7),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: AppColors.gold400.withValues(alpha: 0.45)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.explore_outlined,
                    size: 13, color: AppColors.gold700),
                SizedBox(width: 5),
                Text(
                  'اكتشف تنوع المملكة',
                  style: TextStyle(
                    color: AppColors.gold700,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'استكشف مدن ومناطق المملكة',
            style: TextStyle(
              color: AppColors.navy950,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'وجهات سياحية مميزة توفر لك تجارب ترفيهية، وتاريخية، وطبيعية استثنائية.',
            style: TextStyle(color: Color(0xFF64748B), fontSize: 12),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: list.length.clamp(0, 4),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (_, idx) {
              final c = list[idx];
              final img = ApiService.resolveImageUrl(c['image']?.toString());
              return InkWell(
                onTap: onExplore,
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: AppColors.gold400.withValues(alpha: 0.45),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: img.isNotEmpty
                                  ? Image.network(
                                      img,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, _, _) =>
                                          Container(color: AppColors.navy900),
                                    )
                                  : Container(color: AppColors.navy900),
                            ),
                            if (c['tag'] != null)
                              Positioned(
                                bottom: 6,
                                right: 6,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color:
                                        AppColors.navy950.withValues(alpha: 0.8),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    c['tag'].toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        c['name']?.toString() ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.navy950,
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        c['subtitle']?.toString() ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 10.5,
                        ),
                      ),
                      const SizedBox(height: 3),
                      const Text(
                        'باقات قادمة قريباً',
                        style: TextStyle(
                          color: AppColors.gold700,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class QuickTripPlannerSection extends StatelessWidget {
  final List<Map<String, dynamic>> categories;
  final VoidCallback onExplore;

  const QuickTripPlannerSection({
    super.key,
    required this.categories,
    required this.onExplore,
  });

  @override
  Widget build(BuildContext context) {
    final defaults = [
      {'title': 'عطلة نهاية أسبوع', 'subtitle': '2 - 3 أيام'},
      {'title': 'رحلة عائلية فاخرة', 'subtitle': '4 - 6 أيام'},
      {'title': 'سفاري ومغامرات', 'subtitle': 'حافة العالم والعلا'},
      {'title': 'عمرة ملكية VIP', 'subtitle': 'مكة والمدينة'},
    ];
    final list = categories.isNotEmpty ? categories : defaults;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'خطط رحلتك بسرعة',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: list.length.clamp(0, 4),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.1,
            ),
            itemBuilder: (_, idx) {
              final item = list[idx];
              return InkWell(
                onTap: onExplore,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.navy900,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.gold500.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title']?.toString() ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item['subtitle']?.toString() ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.gold300,
                          fontSize: 10.5,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class BranchesHomeSection extends StatelessWidget {
  final List<Branch> branches;
  final VoidCallback onViewAll;

  const BranchesHomeSection({
    super.key,
    required this.branches,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    if (branches.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'فروع SA في 13 مدينة ومحافظة',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: onViewAll,
                child: const Text('كل الفروع',
                    style: TextStyle(color: AppColors.gold400)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 92,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: branches.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (_, idx) {
                final b = branches[idx];
                return InkWell(
                  onTap: onViewAll,
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    width: 155,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.navy900,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.gold500.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          b.city,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.gold300,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          b.region,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class WhyUsSection extends StatelessWidget {
  const WhyUsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final pillars = const [
      {
        'title': 'تجارب حصرية',
        'desc': 'وصول إلى أماكن وفعاليات لا تُتاح للعامة.',
        'icon': Icons.diamond_outlined,
      },
      {
        'title': 'خصوصية تامة',
        'desc': 'رحلات خاصة بالكامل وفرق تحترم خصوصيتك.',
        'icon': Icons.verified_user_outlined,
      },
      {
        'title': 'ضيافة سعودية أصيلة',
        'desc': 'كرم الضيافة الأصيل بمعايير عالمية رفيعة.',
        'icon': Icons.handshake_outlined,
      },
      {
        'title': 'ضمان أفضل قيمة',
        'desc': 'نطابق أي عرض مماثل ونضمن إلغاءً مرناً.',
        'icon': Icons.workspace_premium_outlined,
      },
    ];
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'لماذا يختارنا نخبة المسافرين؟',
            style: TextStyle(
              color: AppColors.navy950,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'نؤمن بأن الفخامة الحقيقية تكمن في التفاصيل، لذلك نصمم كل رحلة كعمل فني فريد يحكي قصتك الخاصة.',
            style: TextStyle(color: Color(0xFF64748B), fontSize: 12.5),
          ),
          const SizedBox(height: 14),
          ...pillars.map(
            (p) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: AppColors.gold400.withValues(alpha: 0.45),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.navy950,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      p['icon'] as IconData,
                      color: AppColors.gold400,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p['title'] as String,
                          style: const TextStyle(
                            color: AppColors.navy950,
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          p['desc'] as String,
                          style: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.network(
                        ApiService.resolveImageUrl('/images/alula.jpg'),
                        height: 150,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            Container(height: 150, color: AppColors.navy900),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.network(
                        ApiService.resolveImageUrl('/images/pkg-1.jpg'),
                        height: 150,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            Container(height: 150, color: AppColors.navy900),
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.navy950.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: AppColors.gold500.withValues(alpha: 0.6)),
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '13',
                      style: TextStyle(
                        color: AppColors.gold300,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      'فرعاً يغطي المملكة',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CtaBannerSection extends StatelessWidget {
  final VoidCallback onExplore;
  final VoidCallback onContact;

  const CtaBannerSection({
    super.key,
    required this.onExplore,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 18, 16, 4),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF142857), Color(0xFF060D1F)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.gold500.withValues(alpha: 0.5)),
      ),
      child: Column(
        children: [
          const Text(
            'رحلتك الفاخرة تبدأ من هنا',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'احصل على استشارة سفر خاصة أو صمم برنامجك الملكي الآن',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onExplore,
                  child: const Text('استكشف الباقات'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: onContact,
                  child: const Text('استشارة خاصة'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class WeekendDealsSection extends StatelessWidget {
  final List<Map<String, dynamic>> deals;
  final VoidCallback onExplore;

  const WeekendDealsSection({
    super.key,
    required this.deals,
    required this.onExplore,
  });

  @override
  Widget build(BuildContext context) {
    final defaults = [
      {
        'title': 'عطلة سفاري حافة العالم والمخيم الملكي طويق',
        'location': 'الرياض - جبال طويق',
        'discount': 'خصم 25%',
        'rating': '4.9',
        'reviews': '194 تقييم',
        'duration': 'يومان / ليلة واحدة',
        'image': '/images/tuwaiq-edge.jpg',
      },
      {
        'title': 'نهاية أسبوع استجمام في منتجعات العلا',
        'location': 'العلا - مدائن صالح',
        'discount': 'خصم 20%',
        'rating': '5.0',
        'reviews': '142 تقييم',
        'duration': '3 أيام / ليلتان',
        'image': '/images/alula.jpg',
      },
    ];
    final list = deals.isNotEmpty ? deals : defaults;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF2F2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: AppColors.error.withValues(alpha: 0.35)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.local_fire_department,
                    size: 13, color: AppColors.error),
                SizedBox(width: 5),
                Text(
                  'عروض وتخفيضات لفترة محدودة',
                  style: TextStyle(
                    color: Color(0xFFB91C1C),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'عروض عطلة نهاية الأسبوع',
            style: TextStyle(
              color: AppColors.navy950,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'وفر حتى 30% مع باقات حصرية ومميزة صُممت لتمنحك عطلة نهاية أسبوع ساحرة مع كامل خدمات الـ VIP.',
            style: TextStyle(color: Color(0xFF64748B), fontSize: 12),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 270,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: list.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, idx) {
                final d = list[idx];
                final img = ApiService.resolveImageUrl(d['image']?.toString());
                return InkWell(
                  onTap: onExplore,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: 260,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.gold400.withValues(alpha: 0.5),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 150,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (img.isNotEmpty)
                                Image.network(
                                  img,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) =>
                                      Container(color: AppColors.navy900),
                                ),
                              Positioned(
                                top: 10,
                                right: 10,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDC2626),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    d['discount']?.toString() ?? 'خصم 25%',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 8,
                                right: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 9, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.navy950
                                        .withValues(alpha: 0.85),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Text(
                                    d['location']?.toString() ?? '',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 7, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.gold400,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      d['rating']?.toString() ?? '4.9',
                                      style: const TextStyle(
                                        color: AppColors.navy950,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'ممتاز جداً • ${d['reviews'] ?? ''}',
                                    style: const TextStyle(
                                      color: Color(0xFF64748B),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                d['title']?.toString() ?? '',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.navy950,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MedicalTourismHomeSection extends StatelessWidget {
  final List<Map<String, dynamic>> destinations;
  final VoidCallback onOpenMedicalNetwork;
  final VoidCallback onOpenClub;

  const MedicalTourismHomeSection({
    super.key,
    required this.destinations,
    required this.onOpenMedicalNetwork,
    required this.onOpenClub,
  });

  @override
  Widget build(BuildContext context) {
    final defaults = [
      {
        'name': 'أبها',
        'tag': 'منتجع جبلي هادئ',
        'description':
            'تعتبر منحدرات منطقة عسير منطقة مثالية لراغبي الراحة والاسترخاء، فهي محاطة بالجبال والمساحات الخضراء.',
        'image': '/images/asir.jpg',
      },
      {
        'name': 'البحر الأحمر',
        'tag': 'ملاذ شاطئي فاخر',
        'description':
            'برامج استشفاء وتأهيل شاطئية وسط الطبيعة البكر والمياه الصافية.',
        'image': '/images/red-sea.jpg',
      },
      {
        'name': 'العلا',
        'tag': 'سكينة الصحراء والتاريخ',
        'description':
            'تجربة عافية واستجمام وسط الجبال الصخرية والمنتجعات العالمية.',
        'image': '/images/alula.jpg',
      },
    ];
    final list = destinations.isNotEmpty ? destinations : defaults;

    return Container(
      color: const Color(0xFFF1F5F9),
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${list.length} وجهات للسياحة العلاجية في المملكة العربية السعودية',
            style: const TextStyle(
              color: AppColors.navy950,
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'استكشف ملاذات الراحة والاسترخاء والسلام الداخلي بالمملكة مع شبكة طبية معتمدة وخصومات حصرية.',
            style: TextStyle(color: Color(0xFF64748B), fontSize: 12),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 255,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: list.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, idx) {
                final d = list[idx];
                final img = ApiService.resolveImageUrl(d['image']?.toString());
                return InkWell(
                  onTap: onOpenMedicalNetwork,
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    width: 245,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                          color: AppColors.gold400.withValues(alpha: 0.45)),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 135,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (img.isNotEmpty)
                                Image.network(
                                  img,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) =>
                                      Container(color: AppColors.navy900),
                                ),
                              Positioned(
                                bottom: 8,
                                right: 10,
                                child: Text(
                                  d['name']?.toString() ?? '',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                d['description']?.toString() ?? '',
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Color(0xFF475569),
                                  fontSize: 11,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'تفاصيل الوجهة وكيفية الحجز ←',
                                style: TextStyle(
                                  color: Color(0xFF047857),
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: onOpenMedicalNetwork,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFF3D37A), Color(0xFFC9A24B)],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'استعراض الشبكة الطبية في المملكة ←',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.navy950,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.navy950,
              borderRadius: BorderRadius.circular(22),
              border:
                  Border.all(color: AppColors.gold500.withValues(alpha: 0.45)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: AppColors.success.withValues(alpha: 0.4)),
                  ),
                  child: const Text(
                    'بطاقة عضوية نادي SA العلاجي • SA MEDICAL CLUB',
                    style: TextStyle(
                      color: Color(0xFF6EE7B7),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'بطاقة نادي SA العلاجي وخصومات حتى 40% - 50%',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'احصل على عضوية نادي SA العلاجي للاستفادة الحصرية من الشبكة الطبية المعتمدة في كافة مناطق المملكة.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: onOpenClub,
                  child: const Text('اشترك في نادي SA العلاجي'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class TravelRoutesSection extends StatefulWidget {
  final List<Map<String, dynamic>> routes;
  final VoidCallback onExplore;

  const TravelRoutesSection({
    super.key,
    required this.routes,
    required this.onExplore,
  });

  @override
  State<TravelRoutesSection> createState() => _TravelRoutesSectionState();
}

class _TravelRoutesSectionState extends State<TravelRoutesSection> {
  int _selectedHub = 0;

  final _hubs = const ['من الرياض', 'من جدة والمنطقة الغربية', 'من الدمام والشرقية'];

  final _defaultRoutes = const [
    {
      'title': 'العلا (مدائن صالح ومرايا)',
      'subtitle': 'طيران مباشر • 1 ساعة و 45 دقيقة',
      'price': '1,850 ر.س',
      'icon': Icons.flight_takeoff,
    },
    {
      'title': 'أبها وعسير (جبال السودة)',
      'subtitle': 'طيران مباشر • 1 ساعة و 35 دقيقة',
      'price': '1,600 ر.س',
      'icon': Icons.flight_takeoff,
    },
    {
      'title': 'البحر الأحمر وأمالا',
      'subtitle': 'طيران مباشر • ساعتان',
      'price': '2,400 ر.س',
      'icon': Icons.flight_takeoff,
    },
    {
      'title': 'حائل (قصر القشلة ونفود جبة)',
      'subtitle': 'قطار سار الفاخر أو طيران • ساعتان و 50 دقيقة',
      'price': '950 ر.س',
      'icon': Icons.train_outlined,
    },
    {
      'title': 'الدرعية وحافة العالم طويق',
      'subtitle': 'سيارات دفع رباعي VIP • ساعة و 15 دقيقة',
      'price': '750 ر.س',
      'icon': Icons.directions_car_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF9E7),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: AppColors.gold400.withValues(alpha: 0.45)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.near_me_outlined,
                    size: 13, color: AppColors.gold700),
                SizedBox(width: 5),
                Text(
                  'خطوط السير والربط بين المدن',
                  style: TextStyle(
                    color: AppColors.navy950,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'مسارات رائجة للمسافرين داخل المملكة',
            style: TextStyle(
              color: AppColors.navy950,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'تصفح أشهر مسارات التنقل السياحية بين فروع ومناطق المملكة مع متوسط أوقات الرحلات وأفضل الأسعار.',
            style: TextStyle(color: Color(0xFF64748B), fontSize: 12),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _hubs.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, idx) {
                final active = _selectedHub == idx;
                return InkWell(
                  onTap: () => setState(() => _selectedHub = idx),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      gradient: active
                          ? const LinearGradient(
                              colors: [Color(0xFFF3D37A), Color(0xFFC9A24B)],
                            )
                          : null,
                      color: active ? null : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: active
                            ? AppColors.gold500
                            : const Color(0xFFE2E8F0),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: active ? AppColors.navy950 : AppColors.gold600,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _hubs[idx],
                          style: TextStyle(
                            color: AppColors.navy950,
                            fontSize: 12,
                            fontWeight:
                                active ? FontWeight.w900 : FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          ..._defaultRoutes.map(
            (r) => InkWell(
              onTap: widget.onExplore,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.gold400.withValues(alpha: 0.45),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF9E7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        r['icon'] as IconData,
                        color: AppColors.gold700,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            r['title'] as String,
                            style: const TextStyle(
                              color: AppColors.navy950,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            r['subtitle'] as String,
                            style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'ابتداءً من',
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 9.5,
                          ),
                        ),
                        Text(
                          r['price'] as String,
                          style: const TextStyle(
                            color: AppColors.navy950,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
