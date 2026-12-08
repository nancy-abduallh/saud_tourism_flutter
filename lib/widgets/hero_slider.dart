import 'dart:async';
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

class _HeroSliderState extends State<HeroSlider> {
  final PageController _controller = PageController();
  int _page = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || widget.slides.length <= 1 || !_controller.hasClients) {
        return;
      }
      final next = (_page + 1) % widget.slides.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.slides.isEmpty) {
      return SizedBox(height: widget.topInset + 20);
    }
    final total = widget.slides.length;
    final currentStr = (_page + 1).toString().padLeft(2, '0');
    final totalStr = total.toString().padLeft(2, '0');

    return Column(
      children: [
        SizedBox(
          height: 320 + widget.topInset,
          child: PageView.builder(
            controller: _controller,
            itemCount: total,
            onPageChanged: (idx) => setState(() => _page = idx),
            itemBuilder: (context, index) {
              final slide = widget.slides[index];
              final imgUrl = ApiService.resolveImageUrl(slide.image);
              return Stack(
                fit: StackFit.expand,
                children: [
                  if (imgUrl.isNotEmpty)
                    SaImage(
                      url: imgUrl,
                      fit: BoxFit.cover,
                    )
                  else
                    Container(color: AppColors.navy900),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.navy950.withValues(alpha: 0.45),
                          AppColors.navy950.withValues(alpha: 0.94),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        18, widget.topInset + 18, 18, 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          slide.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            height: 1.25,
                          ),
                        ),
                        if (slide.subtitle != null &&
                            slide.subtitle!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              slide.subtitle!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12,
                                height: 1.5,
                              ),
                            ),
                          ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: GoldButton(
                                label: slide.ctaText,
                                onPressed: widget.onPrimary,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.gold300,
                                  side: BorderSide(
                                    color: AppColors.gold400
                                        .withValues(alpha: 0.65),
                                  ),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: widget.onConsult,
                                child: const Text(
                                  'استشارة خاصة',
                                  style: TextStyle(fontWeight: FontWeight.bold),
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
            },
          ),
        ),
        Container(
          color: AppColors.navy950,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$currentStr / $totalStr',
                style: const TextStyle(
                  color: AppColors.gold300,
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Row(
                children: List.generate(total, (i) {
                  final active = i == _page;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: active ? 22 : 8,
                    height: 6,
                    decoration: BoxDecoration(
                      color: active ? AppColors.gold500 : AppColors.navy600,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                }),
              ),
              Row(
                children: [
                  _arrowBtn(Icons.chevron_right, () {
                    final prev = (_page - 1 + total) % total;
                    _controller.animateToPage(prev,
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeInOut);
                  }),
                  const SizedBox(width: 8),
                  _arrowBtn(Icons.chevron_left, () {
                    final next = (_page + 1) % total;
                    _controller.animateToPage(next,
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeInOut);
                  }),
                ],
              ),
            ],
          ),
        ),
      ],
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
          color: AppColors.navy900,
          border: Border.all(color: AppColors.gold400.withValues(alpha: 0.45)),
        ),
        child: Icon(icon, color: AppColors.gold300, size: 18),
      ),
    );
  }
}
