import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class MobileSearchModal extends StatefulWidget {
  final List<Destination> destinations;
  final void Function({String? destination, String? category}) onSearch;

  const MobileSearchModal({
    super.key,
    required this.destinations,
    required this.onSearch,
  });

  static Future<void> show(
    BuildContext context, {
    required List<Destination> destinations,
    required void Function({String? destination, String? category}) onSearch,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: MobileSearchModal(
          destinations: destinations,
          onSearch: onSearch,
        ),
      ),
    );
  }

  @override
  State<MobileSearchModal> createState() => _MobileSearchModalState();
}

class _MobileSearchModalState extends State<MobileSearchModal> {
  String _selectedDest = '';
  String _selectedCat = '';
  DateTime? _selectedDate;
  int _guests = 2;

  final _categories = const [
    {'value': '', 'label': 'كافة التصنيفات'},
    {'value': 'LUXURY', 'label': 'باقات فاخرة'},
    {'value': 'VIP', 'label': 'يخوت VIP'},
    {'value': 'UMRAH', 'label': 'عمرة ملكية'},
    {'value': 'DESERT', 'label': 'سفاري ومغامرات'},
  ];

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now.add(const Duration(days: 7)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateText = _selectedDate == null
        ? 'اختر تاريخ الوصول'
        : '${_selectedDate!.year}-${_selectedDate!.month.toString().padLeft(2, '0')}-${_selectedDate!.day.toString().padLeft(2, '0')}';

    return Container(
      decoration: BoxDecoration(
        color: AppColors.navy950,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(
          top: BorderSide(
            color: AppColors.gold500.withValues(alpha: 0.65),
            width: 1.5,
          ),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.gold500.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.gold500.withValues(alpha: 0.4),
                    ),
                  ),
                  child: const Icon(Icons.auto_awesome,
                      color: AppColors.gold400, size: 20),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'تخصيص وبحث الرحلات الفاخرة',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'اختر وجهتك المفضلة، وتاريخ السفر وعدد الضيوف',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () => Navigator.pop(context),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                    child:
                        const Icon(Icons.close, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Row(
              children: [
                Icon(Icons.location_on_outlined,
                    size: 14, color: AppColors.gold400),
                SizedBox(width: 6),
                Text('الوجهة السياحية',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              isExpanded: true,
              initialValue: _selectedDest,
              dropdownColor: AppColors.navy900,
              items: [
                const DropdownMenuItem(
                  value: '',
                  child: Text('جميع الوجهات بالمملكة'),
                ),
                ...widget.destinations.map(
                  (d) => DropdownMenuItem(
                    value: d.slug,
                    child: Text(d.name, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ],
              onChanged: (v) => setState(() => _selectedDest = v ?? ''),
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Icon(Icons.calendar_month_outlined,
                    size: 14, color: AppColors.gold400),
                SizedBox(width: 6),
                Text('تاريخ الوصول المرغوب',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 6),
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.navy900,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.navy100.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      dateText,
                      style: TextStyle(
                        color: _selectedDate == null
                            ? AppColors.textMuted
                            : Colors.white,
                        fontSize: 13,
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down,
                        color: AppColors.gold400),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('التصنيف / التجربة',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<String>(
                        isExpanded: true,
                        initialValue: _selectedCat,
                        dropdownColor: AppColors.navy900,
                        items: _categories
                            .map(
                              (c) => DropdownMenuItem(
                                value: c['value']!,
                                child: Text(c['label']!,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 12)),
                              ),
                            )
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _selectedCat = v ?? ''),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.people_outline,
                              size: 14, color: AppColors.gold400),
                          SizedBox(width: 4),
                          Text('عدد الضيوف',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<int>(
                        isExpanded: true,
                        initialValue: _guests,
                        dropdownColor: AppColors.navy900,
                        items: [1, 2, 3, 4, 5, 6, 8, 10]
                            .map(
                              (n) => DropdownMenuItem(
                                value: n,
                                child: Text(
                                  n == 1
                                      ? '1 ضيف'
                                      : n == 2
                                          ? '2 ضيفان'
                                          : '$n ضيوف',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => _guests = v ?? 2),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            InkWell(
              onTap: () {
                Navigator.pop(context);
                widget.onSearch(
                  destination: _selectedDest.isEmpty ? null : _selectedDest,
                  category: _selectedCat.isEmpty ? null : _selectedCat,
                );
              },
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFF3D37A),
                      Color(0xFFC9A24B),
                      Color(0xFFD9B563),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search, color: AppColors.navy950, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'استكشاف الباقات والرحلات المطابقة',
                      style: TextStyle(
                        color: AppColors.navy950,
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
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
