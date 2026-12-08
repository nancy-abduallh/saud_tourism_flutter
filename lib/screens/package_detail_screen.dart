import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class PackageDetailScreen extends StatefulWidget {
  final TourismPackage pkg;

  const PackageDetailScreen({super.key, required this.pkg});

  @override
  State<PackageDetailScreen> createState() => _PackageDetailScreenState();
}

class _PackageDetailScreenState extends State<PackageDetailScreen> {
  late TourismPackage _pkg;
  bool _loadingDetails = true;

  @override
  void initState() {
    super.initState();
    _pkg = widget.pkg;
    _fetchDetails();
  }

  Future<void> _fetchDetails() async {
    try {
      final detailed = await ApiService.getPackageBySlug(_pkg.slug);
      if (!mounted) return;
      setState(() {
        _pkg = detailed;
        _loadingDetails = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingDetails = false);
    }
  }

  void _openBookingSheet() {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    int guests = 2;
    bool vipAddon = false;
    bool submitting = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.navy900,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final total = (_pkg.priceSar * guests) + (vipAddon ? 3500 : 0);
            return Directionality(
              textDirection: TextDirection.rtl,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 20,
                  bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'حجز باقة: ${_pkg.title}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: nameCtrl,
                        decoration:
                            const InputDecoration(labelText: 'الاسم الكامل'),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                            labelText: 'البريد الإلكتروني'),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: phoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration:
                            const InputDecoration(labelText: 'رقم الجوال'),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('عدد المسافرين',
                              style: TextStyle(color: Colors.white)),
                          Row(
                            children: [
                              IconButton(
                                onPressed: guests > 1
                                    ? () => setModalState(() => guests--)
                                    : null,
                                icon: const Icon(Icons.remove_circle_outline,
                                    color: AppColors.gold400),
                              ),
                              Text('$guests',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              IconButton(
                                onPressed: guests < _pkg.maxGuests
                                    ? () => setModalState(() => guests++)
                                    : null,
                                icon: const Icon(Icons.add_circle_outline,
                                    color: AppColors.gold400),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('إضافة خدمة كونسيرج VIP (+3,500 ر.س)',
                            style:
                                TextStyle(color: Colors.white, fontSize: 13)),
                        value: vipAddon,
                        activeThumbColor: AppColors.gold500,
                        onChanged: (v) => setModalState(() => vipAddon = v),
                      ),
                      TextField(
                        controller: notesCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                            labelText: 'ملاحظات إضافية (اختياري)'),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.navy800,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('الإجمالي التقديري',
                                style:
                                    TextStyle(color: AppColors.textSecondary)),
                            Text(
                              '${total.toStringAsFixed(0)} ر.س',
                              style: const TextStyle(
                                color: AppColors.gold300,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton(
                        onPressed: submitting
                            ? null
                            : () async {
                                if (nameCtrl.text.trim().isEmpty ||
                                    emailCtrl.text.trim().isEmpty ||
                                    phoneCtrl.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('يرجى تعبئة كافة الحقول'),
                                    ),
                                  );
                                  return;
                                }
                                setModalState(() => submitting = true);
                                try {
                                  final startDate = DateTime.now()
                                      .add(const Duration(days: 7))
                                      .toIso8601String();
                                  final res = await ApiService.createBooking(
                                    packageId: _pkg.id,
                                    fullName: nameCtrl.text.trim(),
                                    email: emailCtrl.text.trim(),
                                    phone: phoneCtrl.text.trim(),
                                    startDate: startDate,
                                    guests: guests,
                                    vipAddon: vipAddon,
                                    notes: notesCtrl.text.trim(),
                                  );
                                  if (!ctx.mounted) return;
                                  Navigator.pop(ctx);
                                  if (!mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: AppColors.success,
                                      content: Text(
                                        'تم تأكيد طلب الحجز بنجاح! رقم المرجع: ${res['reference'] ?? ''}',
                                      ),
                                    ),
                                  );
                                } catch (e) {
                                  setModalState(() => submitting = false);
                                  if (!mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: AppColors.error,
                                      content: Text(e.toString()),
                                    ),
                                  );
                                }
                              },
                        child: submitting
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: AppColors.navy950),
                              )
                            : const Text('تأكيد وإرسال طلب الحجز'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final imgUrl = ApiService.resolveImageUrl(_pkg.coverImage);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(_pkg.title)),
        body: ListView(
          padding: const EdgeInsets.only(bottom: 90),
          children: [
            if (imgUrl.isNotEmpty)
              SizedBox(
                height: 240,
                child: Image.network(
                  imgUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      Container(color: AppColors.navy900),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_pkg.priceSar.toStringAsFixed(0)} ر.س',
                        style: const TextStyle(
                          color: AppColors.gold300,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.schedule,
                              size: 16, color: AppColors.gold400),
                          const SizedBox(width: 5),
                          Text(
                            '${_pkg.days} أيام / ${_pkg.nights} ليالي',
                            style: const TextStyle(color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _pkg.description.isNotEmpty ? _pkg.description : _pkg.summary,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13.5,
                      height: 1.75,
                    ),
                  ),
                  if (_loadingDetails)
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: CircularProgressIndicator(
                            color: AppColors.gold500),
                      ),
                    ),
                  if (_pkg.inclusions.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    const Text(
                      'تشمل الباقة الملكية',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._pkg.inclusions.map(
                      (inc) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle,
                                size: 17, color: AppColors.gold400),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                inc.text,
                                style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (_pkg.itinerary.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    const Text(
                      'برنامج الرحلة اليومي',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ..._pkg.itinerary.map(
                      (day) => Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.navy800,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppColors.gold500.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.gold500,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'اليوم ${day.dayNumber}',
                                style: const TextStyle(
                                  color: AppColors.navy950,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              day.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              day.description,
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 12,
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.navy900,
              border: Border(
                top: BorderSide(
                  color: AppColors.gold500.withValues(alpha: 0.3),
                ),
              ),
            ),
            child: ElevatedButton(
              onPressed: _openBookingSheet,
              child: const Text('احجز هذه التجربة الفاخرة الآن'),
            ),
          ),
        ),
      ),
    );
  }
}
