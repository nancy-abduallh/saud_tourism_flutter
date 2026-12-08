import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';

class ClubScreen extends StatelessWidget {
  const ClubScreen({super.key});

  Future<void> _openClubWeb() async {
    final uri = Uri.parse('https://saudtourism.ksaplatforms.com/club');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final benefits = const [
      {
        'title': 'خصومات حصرية من 40% إلى 50%',
        'desc':
            'تخفيض فوري بنسبة 40% إلى 50% على الباقات المختارة، الإقامات الفاخرة، وبرامج الاستشفاء حول المملكة.',
      },
      {
        'title': 'ترقية مجانية للأجنحة والفلل',
        'desc':
            'أولوية الترقية المجانية للإطلالات البانورامية والفلل الخاصة عند التوفر.',
      },
      {
        'title': 'استقبال خاص وخدمات كبار الشخصيات',
        'desc':
            'أولوية التنسيق لاستقبال المطار بسيارات فارهة وصالات كبار الشخصيات.',
      },
      {
        'title': 'كونسيرج شخصي متاح 24/7',
        'desc':
            'مستشار سفر مخصص للأعضاء لتنظيم الحجوزات وتعديل المواعيد بمرونة كاملة.',
      },
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('نادي SA السياحي VIP')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F1E42), Color(0xFF060D1F)],
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: AppColors.gold500.withValues(alpha: 0.55),
                  width: 1.5,
                ),
              ),
              child: Column(
                children: [
                  const Icon(Icons.workspace_premium,
                      size: 52, color: AppColors.gold400),
                  const SizedBox(height: 10),
                  const Text(
                    'عضوية نادي SA السياحي',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '100 ر.س فقط للشخص الواحد سنوياً',
                    style: TextStyle(
                      color: AppColors.gold300,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'استمتع بخصومات تصل إلى 40% - 50% على كافة حجوزاتك وبرامج السياحة العلاجية حول المملكة.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _openClubWeb,
                    icon: const Icon(Icons.credit_card),
                    label: const Text('اشترك وادفع إلكترونياً الآن بـ 100 ر.س'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'مزايا العضوية الملكية',
              style: TextStyle(
                color: AppColors.gold300,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ...benefits.map(
              (b) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(Icons.verified, color: AppColors.gold400),
                  title: Text(
                    b['title']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      b['desc']!,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
