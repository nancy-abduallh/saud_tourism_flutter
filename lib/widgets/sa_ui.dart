import 'dart:async';
import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

/// Lets Reveal widgets know when the page scrolls.
class RevealScope extends InheritedWidget {
  final ScrollController controller;
  const RevealScope({super.key, required this.controller, required super.child});

  static ScrollController? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<RevealScope>()?.controller;

  @override
  bool updateShouldNotify(RevealScope old) => controller != old.controller;
}

/// Calls [onVisible] once, the first time the child rises into the screen.
class OnVisible extends StatefulWidget {
  final VoidCallback onVisible;
  final Widget child;
  final double margin;
  const OnVisible({
    super.key,
    required this.onVisible,
    required this.child,
    this.margin = 80,
  });

  @override
  State<OnVisible> createState() => _OnVisibleState();
}

class _OnVisibleState extends State<OnVisible> {
  ScrollController? _scroll;
  bool _fired = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = RevealScope.maybeOf(context);
    if (next != _scroll) {
      _scroll?.removeListener(_check);
      _scroll = next;
      _scroll?.addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_fired || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final screenH = MediaQuery.sizeOf(context).height;
    if (top < screenH - widget.margin) {
      _fired = true;
      _scroll?.removeListener(_check);
      widget.onVisible();
    }
  }

  @override
  void dispose() {
    _scroll?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Fade + slide up when scrolled into view (web: `<Reveal>`).
class Reveal extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final double y;
  final double x;
  const Reveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.y = 40,
    this.x = 0,
  });

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
  );
  late final Animation<double> _t =
      CurvedAnimation(parent: _c, curve: AppMotion.ease);
  Timer? _timer;

  void _go() {
    if (widget.delay == Duration.zero) {
      _c.forward();
    } else {
      _timer = Timer(widget.delay, () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnVisible(
      onVisible: _go,
      child: AnimatedBuilder(
        animation: _t,
        builder: (_, child) {
          final v = _t.value.clamp(0.0, 1.0);
          return Opacity(
            opacity: v,
            child: Transform.translate(
              offset: Offset(widget.x * (1 - v), widget.y * (1 - v)),
              child: child,
            ),
          );
        },
        child: widget.child,
      ),
    );
  }
}

/// Fade + slide up that starts by itself after [delay] (hero text stagger).
class FadeUp extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final double y;
  const FadeUp({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.y = 30,
  });

  @override
  State<FadeUp> createState() => _FadeUpState();
}

class _FadeUpState extends State<FadeUp> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
  );
  late final Animation<double> _t =
      CurvedAnimation(parent: _c, curve: AppMotion.ease);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.delay, () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      builder: (_, child) {
        final v = _t.value.clamp(0.0, 1.0);
        return Opacity(
          opacity: v,
          child: Transform.translate(
              offset: Offset(0, widget.y * (1 - v)), child: child),
        );
      },
      child: widget.child,
    );
  }
}

/// Number that counts up from 0 when it appears (web: `<CountUp>`).
class CountUp extends StatefulWidget {
  final double to;
  final int decimals;
  final String suffix;
  final TextStyle style;
  const CountUp({
    super.key,
    required this.to,
    this.decimals = 0,
    this.suffix = '',
    required this.style,
  });

  @override
  State<CountUp> createState() => _CountUpState();
}

class _CountUpState extends State<CountUp> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  );
  late final Animation<double> _t =
      CurvedAnimation(parent: _c, curve: Curves.easeOut);

  String _format(double v) {
    final parts = v.toStringAsFixed(widget.decimals).split('.');
    final whole = parts[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (m) => ',',
    );
    return '${parts.length > 1 ? '$whole.${parts[1]}' : whole}${widget.suffix}';
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnVisible(
      margin: 20,
      onVisible: () => _c.forward(),
      child: AnimatedBuilder(
        animation: _t,
        builder: (_, _) => GoldGradientText(
          _format(widget.to * _t.value),
          style: widget.style,
        ),
      ),
    );
  }
}

/// Gold gradient text (web: .text-gold-gradient).
class GoldGradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign? textAlign;
  const GoldGradientText(this.text, {super.key, required this.style, this.textAlign});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (rect) => AppGradients.gold.createShader(rect),
      child: Text(text, textAlign: textAlign, style: style.copyWith(color: Colors.white)),
    );
  }
}

/// Gold button with the shine sweep (web: .btn-gold).
class GoldButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double fontSize;
  final FontWeight weight;
  final EdgeInsetsGeometry padding;
  final bool expand;
  final double radius;
  const GoldButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.fontSize = 14,
    this.weight = FontWeight.w800,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    this.expand = false,
    this.radius = 12,
  });

  @override
  State<GoldButton> createState() => _GoldButtonState();
}

class _GoldButtonState extends State<GoldButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shine = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  bool _down = false;

  @override
  void dispose() {
    _shine.dispose();
    super.dispose();
  }

  void _press(bool v) {
    setState(() => _down = v);
    if (v) _shine.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _press(true),
      onTapUp: (_) => _press(false),
      onTapCancel: () => _press(false),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _down ? 0.97 : 1,
        duration: const Duration(milliseconds: 120),
        child: Container(
          decoration: BoxDecoration(
            gradient: AppGradients.gold,
            borderRadius: BorderRadius.circular(widget.radius),
            boxShadow: _down ? AppShadows.goldLg : AppShadows.gold,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.radius),
            child: Stack(
              children: [
                Padding(
                  padding: widget.padding,
                  child: Row(
                    mainAxisSize:
                        widget.expand ? MainAxisSize.max : MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.icon != null) ...[
                        Icon(widget.icon,
                            size: widget.fontSize + 4,
                            color: AppColors.navy950),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        child: Text(
                          widget.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.navy950,
                            fontSize: widget.fontSize,
                            fontWeight: widget.weight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: AnimatedBuilder(
                      animation: _shine,
                      builder: (_, _) => FractionalTranslation(
                        translation: Offset(1.3 - 2.6 * _shine.value, 0),
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment(-1, -0.4),
                              end: Alignment(1, 0.4),
                              colors: [
                                Color(0x00FFFFFF),
                                Color(0x99FFFFFF),
                                Color(0x00FFFFFF),
                              ],
                              stops: [0.3, 0.5, 0.7],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Outlined gold button (web: .btn-outline). Fills on press.
class GoldOutlineButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final double fontSize;
  final FontWeight weight;
  final EdgeInsetsGeometry padding;
  final bool onLight;
  final bool expand;
  const GoldOutlineButton({
    super.key,
    required this.label,
    this.onPressed,
    this.fontSize = 14,
    this.weight = FontWeight.w800,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    this.onLight = false,
    this.expand = false,
  });

  @override
  State<GoldOutlineButton> createState() => _GoldOutlineButtonState();
}

class _GoldOutlineButtonState extends State<GoldOutlineButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final light = widget.onLight;
    final border = light ? AppColors.navy900 : AppColors.gold400.withValues(alpha: 0.7);
    final bg = _down
        ? (light ? AppColors.navy900 : AppColors.gold400)
        : Colors.transparent;
    final fg = _down
        ? (light ? AppColors.gold300 : AppColors.navy950)
        : (light ? AppColors.navy900 : AppColors.gold200);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _down = true),
      onTapUp: (_) => setState(() => _down = false),
      onTapCancel: () => setState(() => _down = false),
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: widget.padding,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: border),
        ),
        child: Row(
          mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                widget.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: fg,
                  fontSize: widget.fontSize,
                  fontWeight: widget.weight,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Centered title with eyebrow, gold divider and subtitle (web: `<SectionTitle>`).
class SectionTitle extends StatelessWidget {
  final String? eyebrow;
  final String title;
  final String? subtitle;
  final bool light;
  const SectionTitle({
    super.key,
    this.eyebrow,
    required this.title,
    this.subtitle,
    this.light = false,
  });

  @override
  Widget build(BuildContext context) {
    return Reveal(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 48),
        child: Column(
          children: [
            if (eyebrow != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  eyebrow!.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.gold500,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 4,
                  ),
                ),
              ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.display,
                color: light ? Colors.white : AppColors.navy900,
                fontSize: 30,
                fontWeight: FontWeight.w900,
                height: 1.375,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 64,
                  height: 1,
                  decoration: const BoxDecoration(gradient: AppGradients.gold),
                ),
                const SizedBox(width: 12),
                Transform.rotate(
                  angle: math.pi / 4,
                  child: Container(width: 8, height: 8, color: AppColors.gold400),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 64,
                  height: 1,
                  decoration: const BoxDecoration(gradient: AppGradients.gold),
                ),
              ],
            ),
            if (subtitle != null)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: light
                        ? Colors.white.withValues(alpha: 0.7)
                        : AppColors.navy900.withValues(alpha: 0.6),
                    fontSize: 16,
                    height: 1.8,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Dot with an expanding ring (web: animate-ping).
class PingDot extends StatefulWidget {
  final Color color;
  final Color pingColor;
  final double size;
  final Color? borderColor;
  const PingDot({
    super.key,
    required this.color,
    required this.pingColor,
    this.size = 10,
    this.borderColor,
  });

  @override
  State<PingDot> createState() => _PingDotState();
}

class _PingDotState extends State<PingDot> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  )..repeat();
  late final Animation<double> _t =
      CurvedAnimation(parent: _c, curve: const Cubic(0, 0, 0.2, 1));

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _t,
              builder: (_, _) => Transform.scale(
                scale: 1 + _t.value,
                child: Opacity(
                  opacity: (0.75 * (1 - _t.value)).clamp(0.0, 1.0),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.pingColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.color,
                border: widget.borderColor == null
                    ? null
                    : Border.all(color: widget.borderColor!, width: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Gentle fade in/out loop (web: animate-pulse).
class Pulse extends StatefulWidget {
  final Widget child;
  const Pulse({super.key, required this.child});

  @override
  State<Pulse> createState() => _PulseState();
}

class _PulseState extends State<Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  )..repeat(reverse: true);
  late final Animation<double> _t =
      CurvedAnimation(parent: _c, curve: const Cubic(0.4, 0, 0.6, 1));

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      builder: (_, child) => Opacity(opacity: 1 - 0.5 * _t.value, child: child),
      child: widget.child,
    );
  }
}

/// Network image with a soft fade-in and the web's navy/gold fallback.
class SaImage extends StatelessWidget {
  final String? url;
  final BoxFit fit;
  final Alignment alignment;
  const SaImage({
    super.key,
    this.url,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
  });

  static const Widget _fallback = DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.navy700, AppColors.navy800, Color(0x99A8812F)],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final resolved = ApiService.resolveImageUrl(url);
    if (resolved.isEmpty) return _fallback;
    return Image.network(
      resolved,
      fit: fit,
      alignment: alignment,
      width: double.infinity,
      height: double.infinity,
      frameBuilder: (context, child, frame, sync) {
        if (sync) return child;
        return AnimatedOpacity(
          opacity: frame == null ? 0 : 1,
          duration: const Duration(milliseconds: 500),
          child: child,
        );
      },
      errorBuilder: (_, _, _) => _fallback,
    );
  }
}

/// Shrinks a little while pressed (web: active:scale-95).
class PressScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double scale;
  const PressScale({super.key, required this.child, this.onTap, this.scale = 0.95});

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _down = true),
      onTapUp: (_) => setState(() => _down = false),
      onTapCancel: () => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? widget.scale : 1,
        duration: const Duration(milliseconds: 120),
        child: widget.child,
      ),
    );
  }
}

class StarRating extends StatelessWidget {
  final double rating;
  final double size;
  const StarRating({super.key, required this.rating, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          child: Icon(
            Icons.star,
            size: size,
            color: i < rating.round()
                ? AppColors.gold400
                : AppColors.gold400.withValues(alpha: 0.3),
          ),
        );
      }),
    );
  }
}

/// Dotted gold pattern (web: .bg-pattern). Put it inside a Stack.
class DotPattern extends StatelessWidget {
  final double opacity;
  const DotPattern({super.key, this.opacity = 1});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(painter: _DotPainter(opacity), size: Size.infinite),
    );
  }
}

class _DotPainter extends CustomPainter {
  final double opacity;
  _DotPainter(this.opacity);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = AppColors.gold500.withValues(alpha: 0.15 * opacity);
    for (double y = 12; y < size.height; y += 24) {
      for (double x = 12; x < size.width; x += 24) {
        canvas.drawCircle(Offset(x, y), 1, p);
      }
    }
  }

  @override
  bool shouldRepaint(_DotPainter old) => old.opacity != opacity;
}

/// Round "back to top" button that appears after scrolling (web: FloatingActions).
class ScrollToTopButton extends StatefulWidget {
  final ScrollController controller;
  const ScrollToTopButton({super.key, required this.controller});

  @override
  State<ScrollToTopButton> createState() => _ScrollToTopButtonState();
}

class _ScrollToTopButtonState extends State<ScrollToTopButton> {
  bool _show = false;

  void _on() {
    final s = widget.controller.hasClients && widget.controller.offset > 600;
    if (s != _show) setState(() => _show = s);
  }

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_on);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_on);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !_show,
      child: AnimatedOpacity(
        opacity: _show ? 1 : 0,
        duration: const Duration(milliseconds: 200),
        child: AnimatedScale(
          scale: _show ? 1 : 0.6,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutBack,
          child: GestureDetector(
            onTap: () => widget.controller.animateTo(
              0,
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeInOutCubic,
            ),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.navy900.withValues(alpha: 0.9),
                border: Border.all(color: AppColors.gold500.withValues(alpha: 0.5)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_upward, size: 17, color: AppColors.gold300),
            ),
          ),
        ),
      ),
    );
  }
}

/// Horizontal cards that snap one at a time (web: snap-x snap-mandatory).
class SnapCarousel extends StatefulWidget {
  final int itemCount;
  final double itemWidth;
  final double height;
  final double gap;
  final IndexedWidgetBuilder itemBuilder;
  const SnapCarousel({
    super.key,
    required this.itemCount,
    required this.itemWidth,
    required this.height,
    required this.itemBuilder,
    this.gap = 16,
  });

  @override
  State<SnapCarousel> createState() => _SnapCarouselState();
}

class _SnapCarouselState extends State<SnapCarousel> {
  PageController? _controller;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final fraction =
            ((widget.itemWidth + widget.gap) / c.maxWidth).clamp(0.3, 1.0);
        _controller ??= PageController(viewportFraction: fraction);
        return SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _controller,
            padEnds: false,
            itemCount: widget.itemCount,
            itemBuilder: (ctx, i) => Padding(
              padding: EdgeInsetsDirectional.only(start: widget.gap),
              child: Align(
                alignment: AlignmentDirectional.topStart,
                child: SizedBox(
                  width: widget.itemWidth,
                  child: widget.itemBuilder(ctx, i),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}