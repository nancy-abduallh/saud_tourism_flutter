import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import 'sa_ui.dart';

class StatsSection extends StatelessWidget {
  final PlatformStats? stats;
  const StatsSection({super.key, this.stats});

  @override
  Widget build(BuildContext context) {
    final items = <_StatItem>[
      const _StatItem(13, 0, '', 'فرعاً ومكتباً بالمملكة'),
      _StatItem((stats?.exclusiveExperiences ?? 7).toDouble(), 0, '+', 'وجهات وتجارب حصرية'),
      _StatItem(stats?.averageRating ?? 4.9, 1, '', 'متوسط تقييم الضيوف'),
      const _StatItem(24, 0, '/7', 'دعم وكونسيرج ميداني'),
    ];

    return Container(
      decoration: const BoxDecoration(gradient: AppGradients.navy),
      child: Stack(
        children: [
          const Positioned.fill(child: DotPattern(opacity: 0.6)),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 64, 16, 64),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _cell(items[0], 0)),
                    const SizedBox(width: 32),
                    Expanded(child: _cell(items[1], 1)),
                  ],
                ),
                const SizedBox(height: 32),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _cell(items[2], 2)),
                    const SizedBox(width: 32),
                    Expanded(child: _cell(items[3], 3)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cell(_StatItem s, int i) {
    return Reveal(
      y: 50,
      delay: Duration(milliseconds: 120 * i),
      child: Column(
        children: [
          CountUp(
            to: s.to,
            decimals: s.decimals,
            suffix: s.suffix,
            style: const TextStyle(
              fontFamily: AppFonts.display,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            s.label,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class _StatItem {
  final double to;
  final int decimals;
  final String suffix;
  final String label;
  const _StatItem(this.to, this.decimals, this.suffix, this.label);
}