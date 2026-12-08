import 'dart:ui' as ui;
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import 'sa_ui.dart';

class SaHeader extends StatelessWidget {
  static const double barHeight = 64;
  static const double bannerHeight = 76;

  static double heightFor(BuildContext context, {required bool bannerVisible}) =>
      MediaQuery.paddingOf(context).top +
      barHeight +
      (bannerVisible ? bannerHeight : 0);

  final LiveStreamSettings? liveSettings;
  final bool solid;
  final bool showBanner;
  final VoidCallback? onSearchTap;
  final VoidCallback? onLiveTap;
  final VoidCallback? onDismissBanner;

  const SaHeader({
    super.key,
    this.liveSettings,
    this.solid = false,
    this.showBanner = false,
    this.onSearchTap,
    this.onLiveTap,
    this.onDismissBanner,
  });

  String get _status =>
      liveSettings?.status ??
      ((liveSettings?.isLive ?? false) ? 'LIVE' : 'UPCOMING');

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
    final top = MediaQuery.paddingOf(context).top;
    final status = _status;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 800),
      curve: AppMotion.ease,
      builder: (_, v, child) => Opacity(
        opacity: v.clamp(0.0, 1.0),
        child: Transform.translate(offset: Offset(0, -80 * (1 - v)), child: child),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: _HeaderBackground(solid: solid)),
          Padding(
            padding: EdgeInsets.only(top: top),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showBanner && liveSettings != null)
                  _LiveBanner(
                    status: status,
                    bannerText: liveSettings!.bannerText,
                    onOpen: onLiveTap,
                    onDismiss: onDismissBanner,
                  ),
                _bar(status),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bar(String status) {
    final isLive = status == 'LIVE';
    final isEnded = status == 'ENDED';

    return SizedBox(
      height: barHeight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo + name (right side in RTL)
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.gold500.withValues(alpha: 0.6),
                      width: 2,
                    ),
                  ),
                  child: ClipOval(
                    child: Image.asset('assets/images/logo.png', fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Directionality(
                      textDirection: TextDirection.ltr,
                      child: GoldGradientText(
                        'SA',
                        style: TextStyle(
                          fontFamily: 'Allura',
                          fontSize: 32,
                          height: 1,
                        ),
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -2),
                      child: const Text(
                        'للسياحة',
                        style: TextStyle(
                          fontFamily: AppFonts.display,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.25,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Live pill + search + WhatsApp (left side in RTL)
            Row(
              children: [
                PressScale(
                  scale: 0.95,
                  onTap: onLiveTap,
                  child: _livePill(isLive, isEnded),
                ),
                const SizedBox(width: 8),
                if (onSearchTap != null)
                  PressScale(
                    scale: 0.9,
                    onTap: onSearchTap,
                    child: _iconBox(Icons.search),
                  ),
                const SizedBox(width: 8),
                PressScale(
                  scale: 0.9,
                  onTap: _openWhatsApp,
                  child: _iconBox(Icons.chat_bubble_outline),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconBox(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.gold500.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gold400.withValues(alpha: 0.4)),
      ),
      child: Icon(icon, size: 18, color: AppColors.gold300),
    );
  }

  Widget _livePill(bool isLive, bool isEnded) {
    final Color bg = isLive
        ? AppColors.red600.withValues(alpha: 0.25)
        : isEnded
            ? AppColors.info.withValues(alpha: 0.15)
            : AppColors.gold500.withValues(alpha: 0.15);
    final Color border = isLive
        ? AppColors.red500.withValues(alpha: 0.7)
        : isEnded
            ? AppColors.info.withValues(alpha: 0.5)
            : AppColors.gold500.withValues(alpha: 0.4);
    final Color fg = isLive
        ? AppColors.red200
        : isEnded
            ? AppColors.blue200
            : AppColors.gold300;

    final icon = Icon(
      Icons.podcasts,
      size: 15,
      color: isLive ? AppColors.red400 : AppColors.gold400,
    );

    final pill = Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
        boxShadow: isLive
            ? [
                BoxShadow(
                  color: AppColors.red500.withValues(alpha: 0.4),
                  spreadRadius: 2,
                  blurRadius: 0,
                ),
              ]
            : (isEnded ? null : AppShadows.gold),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          isLive ? Pulse(child: icon) : icon,
          const SizedBox(width: 6),
          Text(
            isLive ? 'مباشر' : 'حفل التدشين',
            style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.w900),
          ),
          if (isLive) ...[
            const SizedBox(width: 6),
            const PingDot(
              size: 8,
              color: AppColors.red500,
              pingColor: AppColors.red400,
            ),
          ],
        ],
      ),
    );
    return isLive ? Pulse(child: pill) : pill;
  }
}

class _HeaderBackground extends StatelessWidget {
  final bool solid;
  const _HeaderBackground({required this.solid});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: AnimatedOpacity(
            opacity: solid ? 0 : 1,
            duration: const Duration(milliseconds: 500),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.navy950.withValues(alpha: 0.8),
                    AppColors.navy950.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: AnimatedOpacity(
            opacity: solid ? 1 : 0,
            duration: const Duration(milliseconds: 500),
            child: ClipRect(
              child: BackdropFilter(
                filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.navy950.withValues(alpha: 0.9),
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.gold500.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LiveBanner extends StatelessWidget {
  final String status;
  final String? bannerText;
  final VoidCallback? onOpen;
  final VoidCallback? onDismiss;

  const _LiveBanner({
    required this.status,
    this.bannerText,
    this.onOpen,
    this.onDismiss,
  });

  String _text() {
    final t = bannerText ?? '';
    switch (status) {
      case 'LIVE':
        return t.isNotEmpty && !t.contains('ترقبوا') && !t.contains('انتهى البث')
            ? t
            : '🔴 بث مباشر الآن: انطلاق وقائع حفل التدشين الرسمي لمنصة SA للسياحة وإطلاق شبكة فروع المملكة (13 فرعاً)';
      case 'ENDED':
        return t.isNotEmpty &&
                !t.contains('بث مباشر الآن') &&
                !t.contains('ترقبوا')
            ? t
            : '🎬 انتهى البث المباشر: يمكنك الآن مشاهدة التسجيل الكامل لوقائع حفل التدشين الرسمي لمنصة SA للسياحة';
      default:
        return t.isNotEmpty &&
                !t.contains('بث مباشر الآن') &&
                !t.contains('انتهى البث')
            ? t
            : '⏳ ترقبوا: انطلاق حفل التدشين الرسمي لمنصة SA للسياحة وفروع المملكة الـ 13';
    }
  }

  @override
  Widget build(BuildContext context) {
    final live = status == 'LIVE';
    final ended = status == 'ENDED';

    final Color via = live
        ? AppColors.red950.withValues(alpha: 0.4)
        : ended
            ? AppColors.blue950.withValues(alpha: 0.4)
            : AppColors.amber950.withValues(alpha: 0.3);
    final Color borderC = live
        ? AppColors.red500.withValues(alpha: 0.4)
        : ended
            ? AppColors.info.withValues(alpha: 0.3)
            : AppColors.gold500.withValues(alpha: 0.3);

    final badgeText = live
        ? 'مباشر الآن 🔴'
        : ended
            ? 'تسجيل الحفل 🎬'
            : 'بث مجدول ⏳';
    final badgeBg = live
        ? AppColors.red500.withValues(alpha: 0.25)
        : ended
            ? AppColors.info.withValues(alpha: 0.2)
            : AppColors.gold500.withValues(alpha: 0.2);
    final badgeBorder = live
        ? AppColors.red500.withValues(alpha: 0.6)
        : ended
            ? AppColors.blue400.withValues(alpha: 0.4)
            : AppColors.gold400.withValues(alpha: 0.4);
    final badgeFg = live
        ? AppColors.red200
        : ended
            ? AppColors.blue200
            : AppColors.gold300;

    final buttonText = live
        ? 'شاهد البث الآن 🔴'
        : ended
            ? 'مشاهدة تسجيل الحفل 🎬'
            : 'تفاصيل الموعد والفعاليات ⏳';

    final Widget icon = live
        ? const PingDot(size: 10, color: AppColors.red500, pingColor: AppColors.red400)
        : ended
            ? const Icon(Icons.tv, size: 14, color: AppColors.blue400)
            : const Pulse(child: Icon(Icons.podcasts, size: 14, color: AppColors.gold400));

    final Widget badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: badgeBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: badgeBorder),
      ),
      child: Text(
        badgeText,
        style: TextStyle(color: badgeFg, fontSize: 10, fontWeight: FontWeight.w900),
      ),
    );

    final BoxDecoration buttonDeco = live
        ? BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.red600, AppColors.rose600, AppColors.amber500],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.red400.withValues(alpha: 0.4)),
            boxShadow: [
              BoxShadow(
                color: AppColors.red600.withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          )
        : ended
            ? BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.blue600, AppColors.navy800],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.blue400.withValues(alpha: 0.5)),
              )
            : BoxDecoration(
                gradient: AppGradients.gold,
                borderRadius: BorderRadius.circular(20),
                boxShadow: AppShadows.gold,
              );

    return Container(
      width: double.infinity,
      height: SaHeader.bannerHeight,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [AppColors.navy950, via, AppColors.navy950],
        ),
        border: Border(bottom: BorderSide(color: borderC)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 20,
            child: Row(
              children: [
                icon,
                const SizedBox(width: 10),
                live ? Pulse(child: badge) : badge,
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _text(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.95),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 26,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PressScale(
                    onTap: onOpen,
                    scale: 0.95,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                      decoration: buttonDeco,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            buttonText,
                            style: TextStyle(
                              color: live || ended ? Colors.white : AppColors.navy950,
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            Icons.west,
                            size: 13,
                            color: live || ended ? Colors.white : AppColors.navy950,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: onDismiss,
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.white.withValues(alpha: 0.6),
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