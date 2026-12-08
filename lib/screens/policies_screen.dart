import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class PoliciesScreen extends StatelessWidget {
  const PoliciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('الشروط والسياسات والخصوصية')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _policyCard(
              'أولاً: شروط الحجز والدفع الإلكتروني',
              [
                'تُعرض جميع أسعار الباقات والخدمات السياحية بالريال السعودي (SAR).',
                'يتم تأكيد الحجز فورياً عند إتمام السداد الإلكتروني عبر مدى أو فيزا أو ماستركارد أو Apple Pay.',
                'في حال اختيار الحجز المبدئي عبر الكونسيرج، يظل الحجز قيد المراجعة حتى التأكيد.',
              ],
            ),
            _policyCard(
              'ثانياً: سياسة الإلغاء والاسترجاع',
              [
                'الإلغاء قبل موعد الرحلة بـ 7 أيام أو أكثر: استرجاع كامل المبلغ 100% أو تعديل مجاني.',
                'الإلغاء قبل 3 إلى 6 أيام: خصم 25% رسوم تشغيلية أو استبدال برصيد مفتوح.',
                'يتم رد المبالغ المستحقة على نفس وسيلة الدفع خلال 5 إلى 14 يوم عمل.',
              ],
            ),
            _policyCard(
              'ثالثاً: سياسة الخصوصية وأمن البيانات',
              [
                'لا يتم مشاركة بيانات العملاء مع أي أطراف خارجية غير مرتبطة بالخدمة.',
                'تتم معالجة المدفوعات عبر بوابات Moyasar وتمارا وتابي وMISpay المرخصة من البنك المركزي السعودي.',
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _policyCard(String title, List<String> points) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.gold300,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ...points.map(
              (p) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ', style: TextStyle(color: AppColors.gold400)),
                    Expanded(
                      child: Text(
                        p,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
