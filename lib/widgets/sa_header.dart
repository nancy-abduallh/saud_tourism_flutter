import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class SaHeader extends StatelessWidget {
  final LiveStreamSettings? liveSettings;
  final VoidCallback? onSearchTap;
  final VoidCallback? onLiveTap;

  const SaHeader({
    super.key,
    this.liveSettings,
    this.onSearchTap,
    this.onLiveTap,
  });

  Future<void> _openWhatsApp() async {
    final uri = Uri.parse(
      'https://wa.me/966571713078?text=%D9%85%D8%B1%D8%AD%D8%A8%D8%A7%D9%8B%20%D9%83%D9%88%D9%86%D8%B3%D9%8A%D8%B1%D8%AC%20SA%20%D9%84%D9%84%D8%B3%D9%8A%D8%A7%D8%AD%D8%A9',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLive = liveSettings?.isLive == true || liveSettings?.status == 'LIVE';
    final isEnded = liveSettings?.status == 'ENDED';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (liveSettings == null || liveSettings!.bannerEnabled)
          InkWell(
            onTap: onLiveTap,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.navy900,
                    isLive
                        ? const Color(0xFF7F1D1D).withValues(alpha: 0.45)
                        : AppColors.gold700.withValues(alpha: 0.35),
                    AppColors.navy900,
                  ],
                ),
                border: Border(
                  bottom: BorderSide(
                    color: isLive
                        ? AppColors.error.withValues(alpha: 0.45)
                        : AppColors.gold500.withValues(alpha: 0.35),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: (isLive ? AppColors.error : AppColors.gold500)
                          .withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: (isLive ? AppColors.error : AppColors.gold500)
                            .withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      isLive
                          ? 'مباشر الآن 🔴'
                          : isEnded
                              ? 'تسجيل الحفل 🎬'
                              : 'بث مجدول ⏳',
                      style: TextStyle(
                        color:
                            isLive ? const Color(0xFFFECACA) : AppColors.gold300,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      liveSettings?.bannerText?.isNotEmpty == true
                          ? liveSettings!.bannerText!
                          : '⏳ ترقبوا: انطلاق حفل التدشين الرسمي لمنصة SA للسياحة وفروع المملكة الـ 13',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.arrow_back_ios_new,
                    size: 11,
                    color: AppColors.gold300,
                  ),
                ],
              ),
            ),
          ),
        Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.navy950.withValues(alpha: 0.95),
            border: Border(
              bottom: BorderSide(
                color: AppColors.gold500.withValues(alpha: 0.2),
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Right (Start in RTL): Logo + SA للسياحة
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.navy900,
                      border: Border.all(
                        color: AppColors.gold500.withValues(alpha: 0.65),
                        width: 1.8,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 9),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'SA',
                        style: TextStyle(
                          fontFamily: 'Allura',
                          fontSize: 30,
                          height: 0.92,
                          color: AppColors.gold300,
                        ),
                      ),
                      Text(
                        'للسياحة',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Left (End in RTL): Live Pill + Search Button + WhatsApp Concierge
              Row(
                children: [
                  InkWell(
                    onTap: onLiveTap,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      height: 38,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: isLive
                            ? AppColors.error.withValues(alpha: 0.22)
                            : isEnded
                                ? AppColors.info.withValues(alpha: 0.16)
                                : AppColors.gold500.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isLive
                              ? AppColors.error.withValues(alpha: 0.7)
                              : isEnded
                                  ? AppColors.info.withValues(alpha: 0.5)
                                  : AppColors.gold500.withValues(alpha: 0.45),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.podcasts,
                            size: 15,
                            color: isLive ? AppColors.error : AppColors.gold400,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            isLive ? 'مباشر' : 'حفل التدشين',
                            style: TextStyle(
                              color: isLive
                                  ? const Color(0xFFFECACA)
                                  : isEnded
                                      ? const Color(0xFFBFDBFE)
                                      : AppColors.gold300,
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 7),
                  if (onSearchTap != null)
                    InkWell(
                      onTap: onSearchTap,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AppColors.gold500.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.gold400.withValues(alpha: 0.45),
                          ),
                        ),
                        child: const Icon(
                          Icons.search,
                          color: AppColors.gold300,
                          size: 18,
                        ),
                      ),
                    ),
                  const SizedBox(width: 7),
                  InkWell(
                    onTap: _openWhatsApp,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.gold500.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.gold400.withValues(alpha: 0.45),
                        ),
                      ),
                      child: const Icon(
                        Icons.chat_bubble_outline,
                        color: AppColors.gold300,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
