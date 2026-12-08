import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class OwnerMessageSection extends StatelessWidget {
  final SiteSettings? settings;
  final VoidCallback onExplorePackages;
  final VoidCallback onViewBranches;

  const OwnerMessageSection({
    super.key,
    this.settings,
    required this.onExplorePackages,
    required this.onViewBranches,
  });

  @override
  Widget build(BuildContext context) {
    final ownerName = settings?.ownerName ?? 'سعود الشمري';
    final ownerTitle = settings?.ownerTitle ?? 'المالك';
    final messageText = settings?.ownerMessage ?? '';

    final defaultParagraphs = [
      'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
      'السلام عليكم ورحمة الله وبركاته',
      'يسعدني ويشرفني في بداية كلمتي ان اعرفكم بنفسي: اخوكم / $ownerName — الشركة السياحية.',
      'السياحة ليست مجرد رحلة إلى وجهة جديدة، بل هي تجربة تصنع الذكريات، وتفتح آفاقاً للتعرف على ثقافات مختلفة، واكتشاف جمال العالم.',
      'نحن في شركتنا السياحية في وطننا المعطاء المملكة العربية السعودية في ظل قيادة سيدي خادم الحرمين الشريفين الملك / سلمان بن عبدالعزيز آل سعود حفظه الله وولي عهده الأمين سيدي صاحب السمو الملكي الأمير / محمد بن سلمان بن عبدالعزيز، واتباعاً لرؤية 2030، ولكل رحلة حكاية تستحق أن تُروى، ولكل مسافر تجربة تستحق أن تكون استثنائية. ومن هذا المنطلق، نحرص على تقديم خدمات سياحية متكاملة ترتقي بتطلعات عملائنا، وتجمع بين الجودة والتميز والراحة والأمان.',
      'إن طموحنا لا يقتصر على تنظيم الرحلات، بل يتجاوز ذلك إلى بناء الثقة، وصناعة تجارب سياحية لا تُنسى، وأن نكون دائماً الخيار الأول لكل من يبحث عن التميز في عالم السفر والسياحة.',
      'أرحب بكم، وأتطلع إلى أن نكون جزءاً من أجمل رحلاتكم وذكرياتكم.',
      'والسلام عليكم ورحمة الله وبركاته',
    ];

    final paragraphs = messageText.length > 50
        ? messageText
            .split(RegExp(r'\n+'))
            .map((p) => p.trim())
            .where((p) => p.isNotEmpty)
            .toList()
        : defaultParagraphs;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        children: [
          // Top Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.gold500.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.gold500.withValues(alpha: 0.4)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.auto_awesome, size: 13, color: AppColors.gold400),
                SizedBox(width: 6),
                Text(
                  'كلمة القيادة والرؤية',
                  style: TextStyle(
                    color: AppColors.gold300,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              children: [
                const TextSpan(text: 'كلمة الأستاذ / '),
                TextSpan(
                  text: ownerName,
                  style: const TextStyle(color: AppColors.gold300),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$ownerTitle — الشركة السياحية (SA للسياحة)',
            style: TextStyle(
              color: AppColors.gold300.withValues(alpha: 0.85),
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          // Main Continuous Luxury Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF0F1E42), Color(0xFF08122B), Color(0xFF050B1B)],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.gold500.withValues(alpha: 0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.55),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // VIP Portrait Seal Card with Gold Outer Halo
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: LinearGradient(
                      colors: [
                        AppColors.gold300.withValues(alpha: 0.45),
                        AppColors.gold500.withValues(alpha: 0.3),
                        AppColors.warning.withValues(alpha: 0.45),
                      ],
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF040816),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.gold500.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.gold500.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: AppColors.gold500.withValues(alpha: 0.4),
                                ),
                              ),
                              child: Row(
                                children: const [
                                  Icon(Icons.verified_user,
                                      size: 12, color: AppColors.gold300),
                                  SizedBox(width: 5),
                                  Text(
                                    'رؤية 2030',
                                    style: TextStyle(
                                      color: AppColors.gold300,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'SA-TOURISM',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.55),
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.gold400, width: 2),
                            gradient: LinearGradient(
                              colors: [
                                AppColors.gold300.withValues(alpha: 0.3),
                                const Color(0xFF040816),
                                AppColors.gold500.withValues(alpha: 0.25),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.gold500.withValues(alpha: 0.35),
                                blurRadius: 16,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                'SA',
                                style: TextStyle(
                                  fontFamily: 'Allura',
                                  fontSize: 48,
                                  height: 1.0,
                                  color: AppColors.gold300,
                                ),
                              ),
                              Text(
                                'LEADERSHIP',
                                style: TextStyle(
                                  color: AppColors.gold300,
                                  fontSize: 8,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'الأستاذ / $ownerName',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$ownerTitle — الشركة السياحية',
                          style: const TextStyle(
                            color: AppColors.gold400,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.only(top: 10),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: AppColors.gold500.withValues(alpha: 0.25),
                              ),
                            ),
                          ),
                          child: Text(
                            'صانع تجارب سياحية سعودية بمعايير عالمية',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 11,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0B1430),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.gold500.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: AppColors.gold400,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    ownerName,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color:
                                      AppColors.gold500.withValues(alpha: 0.22),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color:
                                        AppColors.gold500.withValues(alpha: 0.35),
                                  ),
                                ),
                                child: Text(
                                  '$ownerTitle — الشركة السياحية',
                                  style: const TextStyle(
                                    color: AppColors.gold300,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // Intro Header
                Container(
                  padding: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.gold500.withValues(alpha: 0.25),
                      ),
                    ),
                  ),
                  child: Row(
                    children: const [
                      Text(
                        '”',
                        style: TextStyle(
                          color: AppColors.gold400,
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'رسالة من القلب إلى ضيوفنا الكرام',
                        style: TextStyle(
                          color: AppColors.gold400,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Editorial Paragraphs
                ...paragraphs.asMap().entries.map((entry) {
                  final i = entry.key;
                  final para = entry.value;
                  final hasBasmala =
                      para.contains('بسم الله') || para.contains('بِسْمِ اللَّهِ');
                  final hasSalam = para.contains('السلام عليكم ورحمة الله وبركاته');
                  final isIntro = para.contains('يسعدني ويشرفني') ||
                      para.contains('أعرفكم بنفسي') ||
                      para.contains('اعرفكم بنفسي');
                  final isCallout = para.contains('السياحة ليست مجرد رحلة');
                  final isRoyalTribute = para.contains('خادم الحرمين') ||
                      para.contains('القيادة الرشيدة') ||
                      para.contains('سلمان بن عبدالعزيز') ||
                      para.contains('رؤية 2030');
                  final hasFarewell =
                      para.trim() == 'والسلام عليكم ورحمة الله وبركاته' ||
                          (para.includesFarewell(i));
                  final isWelcoming = para.contains('أرحب بكم');

                  if (hasBasmala) {
                    return const Padding(
                      padding: EdgeInsets.only(bottom: 6),
                      child: Text(
                        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                        style: TextStyle(
                          color: AppColors.gold300,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }

                  if (hasSalam && i <= 2) {
                    return Container(
                      padding: const EdgeInsets.only(bottom: 8),
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: AppColors.gold500.withValues(alpha: 0.2),
                          ),
                        ),
                      ),
                      child: Text(
                        para,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 12,
                        ),
                      ),
                    );
                  }

                  if (isIntro) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.gold500.withValues(alpha: 0.18),
                            AppColors.gold500.withValues(alpha: 0.06),
                            Colors.transparent,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.gold500.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Text(
                        para,
                        style: const TextStyle(
                          color: AppColors.gold200,
                          fontSize: 12,
                          height: 1.7,
                        ),
                      ),
                    );
                  }

                  if (isCallout) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsetsDirectional.only(start: 10),
                      decoration: const BoxDecoration(
                        border: BorderDirectional(
                          start: BorderSide(color: AppColors.gold400, width: 3),
                        ),
                      ),
                      child: Text(
                        para,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          height: 1.7,
                        ),
                      ),
                    );
                  }

                  if (isRoyalTribute) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF07102A),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.gold500.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.only(bottom: 8),
                            margin: const EdgeInsets.only(bottom: 8),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: AppColors.gold500.withValues(alpha: 0.25),
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Row(
                                    children: const [
                                      Icon(Icons.verified_user,
                                          size: 15, color: AppColors.gold400),
                                      SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          'في ظل القيادة الرشيدة ورؤية المملكة 2030',
                                          style: TextStyle(
                                            color: AppColors.gold300,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.success
                                        .withValues(alpha: 0.18),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: AppColors.success
                                          .withValues(alpha: 0.45),
                                    ),
                                  ),
                                  child: const Text(
                                    '🇸🇦 وطن العطاء والانتماء',
                                    style: TextStyle(
                                      color: Color(0xFF6EE7B7),
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            para,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.95),
                              fontSize: 11.5,
                              height: 1.8,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (hasFarewell) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        para,
                        style: const TextStyle(
                          color: AppColors.gold300,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }

                  if (isWelcoming) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        para,
                        style: const TextStyle(
                          color: AppColors.gold200,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      para,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.88),
                        fontSize: 11.5,
                        height: 1.75,
                      ),
                    ),
                  );
                }),

                // Signature & CTAs
                Container(
                  margin: const EdgeInsets.only(top: 14),
                  padding: const EdgeInsets.only(top: 14),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: AppColors.gold500.withValues(alpha: 0.25),
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'أخوكم / $ownerName',
                        style: const TextStyle(
                          color: AppColors.gold300,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$ownerTitle — الشركة السياحية',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: onExplorePackages,
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 11, horizontal: 14),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFF3D37A),
                                      Color(0xFFC9A24B),
                                      Color(0xFF997426),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'استكشف تجاربنا الفاخرة',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColors.navy950,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          InkWell(
                            onTap: onViewBranches,
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 11, horizontal: 14),
                              decoration: BoxDecoration(
                                color: AppColors.gold500.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.gold500.withValues(alpha: 0.45),
                                ),
                              ),
                              child: Row(
                                children: const [
                                  Icon(Icons.location_on_outlined,
                                      size: 14, color: AppColors.gold300),
                                  SizedBox(width: 5),
                                  Text(
                                    'فروعنا الـ 13',
                                    style: TextStyle(
                                      color: AppColors.gold300,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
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
}

extension on String {
  bool includesFarewell(int index) {
    return contains('والسلام عليكم') && index >= 5;
  }
}
