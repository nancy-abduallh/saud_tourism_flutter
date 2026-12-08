import 'dart:async';
import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import 'sa_ui.dart';

class HeroSlider extends StatefulWidget {
  final List<HeroSlide> slides;
  final double topInset;
  final VoidCallback onPrimary;
  final VoidCallback onConsult;

  const HeroSlider({
    super.key,
    required this.slides,
    this.topInset = 0,
    required this.onPrimary,
    required this.onConsult,
  });

  @override
  State<HeroSlider> createState() => _HeroSliderState();
}

class _HeroSliderState extends State<HeroSlider> with TickerProviderStateMixin {
  static const int _durationSec = 6;

  final PageController _controller = PageController();
  late final AnimationController _particleCtrl;
  late final AnimationController _progressCtrl;
  int _page = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _particleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
    _progressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: _durationSec),
    )..forward();
    _startAutoPlay();
  }

  void _startAutoPlay() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: _durationSec), (_) {
      if (!mounted || widget.slides.length <= 1 || !_controller.hasClients) {
        return;
      }
      final next = (_page + 1) % widget.slides.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _particleCtrl.dispose();
    _progressCtrl.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    if (!_controller.hasClients) return;
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.slides.isEmpty) {
      return SizedBox(height: widget.topInset + 20);
    }
    final total = widget.slides.length;
    final currentStr = (_page + 1).toString().padLeft(2, '0');
    final totalStr = total.toString().padLeft(2, '0');

    return SizedBox(
      height: 410 + widget.topInset,
      child: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: total,
            onPageChanged: (idx) {
              setState(() => _page = idx);
              _progressCtrl.forward(from: 0);
              _startAutoPlay();
            },
            itemBuilder: (context, index) {
              final slide = widget.slides[index];
              final imgUrl = ApiService.resolveImageUrl(slide.image);
              return _HeroSlideBg(
                imgUrl: imgUrl,
                isActive: index == _page,
              );
            },
          ),
          // Directional & bottom navy gradients matching HeroSlider.tsx
          IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [
                    AppColors.navy950.withValues(alpha: 0.90),
                    AppColors.navy950.withValues(alpha: 0.45),
                    AppColors.navy950.withValues(alpha: 0.12),
                  ],
                ),
              ),
            ),
          ),
          IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  stops: const [0.0, 0.55, 1.0],
                  colors: [
                    AppColors.navy950,
                    AppColors.navy950.withValues(alpha: 0.45),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Floating gold particles
          IgnorePointer(
            child: AnimatedBuilder(
              animation: _particleCtrl,
              builder: (_, _) {
                return LayoutBuilder(
                  builder: (_, constraints) {
                    return Stack(
                      children: List.generate(14, (i) {
                        final phase = (_particleCtrl.value + i * 0.13) % 1.0;
                        final dy = math.sin(phase * math.pi * 2) * 18;
                        final op = (math.sin(phase * math.pi) * 0.85)
                            .clamp(0.0, 0.85);
                        final leftFrac = ((i * 73) % 100) / 100.0;
                        final topFrac = ((i * 41) % 80) / 100.0;
                        return Positioned(
                          left: constraints.maxWidth * leftFrac,
                          top: constraints.maxHeight * topFrac + dy,
                          child: Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.gold300.withValues(alpha: op),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                );
              },
            ),
          ),
          // Foreground content + controls inside hero
          Padding(
            padding: EdgeInsets.fromLTRB(16, widget.topInset + 22, 16, 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 420),
                  switchInCurve: AppMotion.ease,
                  child: _HeroSlideCopy(
                    key: ValueKey('copy_${widget.slides[_page].id}_$_page'),
                    slide: widget.slides[_page],
                    onPrimary: widget.onPrimary,
                    onConsult: widget.onConsult,
                  ),
                ),
                if (total > 1) ...[
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Counter (01 / 05) in LTR
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.0,
                            ),
                            children: [
                              TextSpan(
                                text: currentStr,
                                style: const TextStyle(color: AppColors.gold300),
                              ),
                              TextSpan(
                                text: ' / $totalStr',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.45),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Progress indicator bars
                      Row(
                        children: List.generate(total, (i) {
                          final active = i == _page;
                          return GestureDetector(
                            onTap: () => _goTo(i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 350),
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: active ? 42 : 10,
                              height: 6,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.28),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: active
                                  ? AnimatedBuilder(
                                      animation: _progressCtrl,
                                      builder: (_, _) => Align(
                                        alignment: Alignment.centerRight,
                                        child: FractionallySizedBox(
                                          widthFactor:
                                              _progressCtrl.value.clamp(0.05, 1.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              gradient: AppGradients.gold,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  : null,
                            ),
                          );
                        }),
                      ),
                      const SizedBox(width: 12),
                      // Prev / Next arrows
                      _arrowBtn(Icons.chevron_right, () {
                        _goTo((_page - 1 + total) % total);
                      }),
                      const SizedBox(width: 6),
                      _arrowBtn(Icons.chevron_left, () {
                        _goTo((_page + 1) % total);
                      }),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _arrowBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.navy900.withValues(alpha: 0.8),
          border: Border.all(color: AppColors.gold400.withValues(alpha: 0.5)),
        ),
        child: Icon(icon, color: AppColors.gold300, size: 18),
      ),
    );
  }
}

class _HeroSlideBg extends StatelessWidget {
  final String imgUrl;
  final bool isActive;
  const _HeroSlideBg({required this.imgUrl, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.15, end: isActive ? 1.0 : 1.08),
      duration: const Duration(seconds: 8),
      curve: Curves.linear,
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: imgUrl.isNotEmpty
          ? SaImage(url: imgUrl, fit: BoxFit.cover)
          : Container(color: AppColors.navy900),
    );
  }
}

class _HeroSlideCopy extends StatelessWidget {
  final HeroSlide slide;
  final VoidCallback onPrimary;
  final VoidCallback onConsult;

  const _HeroSlideCopy({
    super.key,
    required this.slide,
    required this.onPrimary,
    required this.onConsult,
  });

  Widget _buildTitle() {
    final t = slide.title;
    if (t.contains('..')) {
      final parts = t.split('..');
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (b) => AppGradients.gold.createShader(b),
            child: Text(
              parts[0].trim(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w900,
                height: 1.25,
              ),
            ),
          ),
          Text(
            parts.sublist(1).join(' ').trim(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w900,
              height: 1.25,
            ),
          ),
        ],
      );
    }
    if (t.contains('بفخامة')) {
      final parts = t.split('بفخامة');
      return RichText(
        text: TextSpan(
          style: const TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.w900,
            height: 1.25,
          ),
          children: [
            TextSpan(text: parts[0]),
            const TextSpan(
              text: 'بفخامة',
              style: TextStyle(color: AppColors.gold400),
            ),
            if (parts.length > 1) TextSpan(text: parts[1]),
          ],
        ),
      );
    }
    return Text(
      t,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 25,
        fontWeight: FontWeight.w900,
        height: 1.25,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (slide.titleEn != null && slide.titleEn!.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 24,
                    height: 1.5,
                    decoration: BoxDecoration(gradient: AppGradients.gold),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      slide.titleEn!.toUpperCase(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.gold300,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2.8,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        _buildTitle(),
        if (slide.subtitle != null && slide.subtitle!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              slide.subtitle!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.82),
                fontSize: 12.5,
                height: 1.55,
              ),
            ),
          ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: GoldButton(
                label: slide.ctaText,
                onPressed: onPrimary,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.gold300,
                  backgroundColor: AppColors.navy900.withValues(alpha: 0.45),
                  side: BorderSide(
                    color: AppColors.gold400.withValues(alpha: 0.65),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: onConsult,
                child: const Text(
                  'استشارة خاصة',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
