import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class MedicalTourismScreen extends StatefulWidget {
  const MedicalTourismScreen({super.key});

  @override
  State<MedicalTourismScreen> createState() => _MedicalTourismScreenState();
}

class _MedicalTourismScreenState extends State<MedicalTourismScreen> {
  bool _loading = true;
  String? _error;

  List<MedicalCenter> _allItems = [];
  List<MedicalCenter> _items = [];
  List<MedicalRegion> _regions = [];
  List<MedicalTown> _towns = [];
  int _total = 0;
  int _totalCenters = 0;
  int _page = 1;
  int _totalPages = 1;
  static const int _pageSize = 25;

  int? _selectedRegionId;
  int? _selectedTownId;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _fetchData({int page = 1}) async {
    if (_allItems.isNotEmpty) {
      _applyFilters(page: page);
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await ApiService.getMedicalTourism(page: 1, limit: 25);
      if (!mounted) return;
      _allItems = res.items;
      _regions = res.regions;
      _towns = res.towns;
      _totalCenters = res.totalCenters > 0 ? res.totalCenters : _allItems.length;
      _applyFilters(page: page);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  void _applyFilters({int page = 1}) {
    var filtered = _allItems;
    if (_selectedRegionId != null) {
      filtered =
          filtered.where((c) => c.regionId == _selectedRegionId).toList();
    }
    if (_selectedTownId != null) {
      filtered = filtered.where((c) => c.townId == _selectedTownId).toList();
    }
    final q = _searchCtrl.text.trim().toLowerCase();
    if (q.isNotEmpty) {
      filtered = filtered
          .where((c) =>
              c.name.toLowerCase().contains(q) ||
              c.category.toLowerCase().contains(q) ||
              c.townName.toLowerCase().contains(q) ||
              c.regionName.toLowerCase().contains(q))
          .toList();
    }
    final total = filtered.length;
    final totalPages = (total / _pageSize).ceil().clamp(1, 9999);
    final safePage = page.clamp(1, totalPages);
    final start = (safePage - 1) * _pageSize;
    final end = (start + _pageSize).clamp(0, total);
    setState(() {
      _items = filtered.sublist(start, end);
      _total = total;
      _page = safePage;
      _totalPages = totalPages;
      _loading = false;
    });
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _showCenterDetails(MedicalCenter center) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.navy900,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.7,
            maxChildSize: 0.92,
            builder: (_, scrollCtrl) => ListView(
              controller: scrollCtrl,
              padding: const EdgeInsets.all(20),
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: AppColors.navy300.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                Text(
                  center.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${center.category} • ${center.townName} - ${center.regionName}',
                  style: const TextStyle(color: AppColors.gold300, fontSize: 12),
                ),
                if (center.gift) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.gold500.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: AppColors.gold500.withValues(alpha: 0.4)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.card_giftcard,
                            size: 16, color: AppColors.gold300),
                        SizedBox(width: 6),
                        Text(
                          'يشمل مزايا وهدايا إضافية لضيوف SA',
                          style: TextStyle(
                            color: AppColors.gold300,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (center.discounts.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'الخصومات والمزايا الطبية المعتمدة',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...center.discounts.map(
                    (d) => Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 9),
                      decoration: BoxDecoration(
                        color: AppColors.navy800,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: AppColors.gold500.withValues(alpha: 0.25)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              d.label,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          if (d.value.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.success.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                d.value,
                                style: const TextStyle(
                                  color: Color(0xFF6EE7B7),
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                if (center.address != null && center.address!.isNotEmpty)
                  _infoTile(Icons.location_on_outlined, center.address!),
                if (center.phone != null && center.phone!.isNotEmpty)
                  _infoTile(Icons.phone_outlined, center.phone!,
                      onTap: () => _openUrl('tel:${center.phone}')),
                if (center.mobile != null && center.mobile!.isNotEmpty)
                  _infoTile(Icons.smartphone_outlined, center.mobile!,
                      onTap: () => _openUrl('tel:${center.mobile}')),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (center.mapUrl != null && center.mapUrl!.isNotEmpty)
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _openUrl(center.mapUrl!),
                          icon: const Icon(Icons.map_outlined, size: 18),
                          label: const Text('الموقع على الخريطة'),
                        ),
                      ),
                    if (center.website != null && center.website!.isNotEmpty) ...[
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _openUrl(center.website!),
                          icon: const Icon(Icons.language, size: 18),
                          label: const Text('الموقع الإلكتروني'),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoTile(IconData icon, String text, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Icon(icon, size: 18, color: AppColors.gold400),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final availableTowns = _selectedRegionId == null
        ? _towns
        : _towns.where((t) => t.regionId == _selectedRegionId).toList();

    return SafeArea(
      child: Column(
        children: [
          // Dark Navy Hero Header (matching Image 31)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            color: AppColors.navy950,
            child: Column(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.navy900,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: AppColors.gold500.withValues(alpha: 0.4)),
                  ),
                  child: const Text(
                    '✨ الشبكة الطبية المعتمدة • SA للسياحة',
                    style: TextStyle(
                      color: AppColors.gold300,
                      fontSize: 10.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'الشبكة الطبية في المملكة العربية السعودية',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.gold300,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _medicalStatBox('${_regions.length}', 'مناطق'),
                    const SizedBox(width: 8),
                    _medicalStatBox('${_towns.length}', 'مدينة مفعلة'),
                    const SizedBox(width: 8),
                    _medicalStatBox('$_totalCenters', 'مركز طبي'),
                  ],
                ),
              ],
            ),
          ),

          // White Content Body
          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  if (_regions.isNotEmpty)
                    Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        children: [
                          _regionChip(null, 'كل المناطق ($_totalCenters)'),
                          ..._regions.map(
                              (r) => _regionChip(r.id, r.name)),
                        ],
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: TextField(
                            controller: _searchCtrl,
                            style: const TextStyle(
                                color: AppColors.navy950, fontSize: 12),
                            onSubmitted: (_) => _fetchData(page: 1),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFFF8FAFC),
                              hintText: 'ابحث باسم المركز...',
                              hintStyle: const TextStyle(
                                  color: Color(0xFF94A3B8), fontSize: 12),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              prefixIcon: const Icon(Icons.search,
                                  color: AppColors.navy950, size: 18),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                    color: Color(0xFFE2E8F0)),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 2,
                          child: DropdownButtonFormField<int?>(
                            isExpanded: true,
                            initialValue: _selectedTownId,
                            dropdownColor: Colors.white,
                            style: const TextStyle(
                                color: AppColors.navy950, fontSize: 12),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFFF8FAFC),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                    color: Color(0xFFE2E8F0)),
                              ),
                            ),
                            items: [
                              const DropdownMenuItem<int?>(
                                value: null,
                                child: Text('كل المدن'),
                              ),
                              ...availableTowns.map(
                                (t) => DropdownMenuItem<int?>(
                                  value: t.id,
                                  child: Text(t.name,
                                      overflow: TextOverflow.ellipsis),
                                ),
                              ),
                            ],
                            onChanged: (val) {
                              setState(() => _selectedTownId = val);
                              _fetchData(page: 1);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '🩺 جميع المراكز الطبية المعتمدة',
                          style: TextStyle(
                            color: AppColors.navy950,
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          'الإجمالي: $_total',
                          style: const TextStyle(
                              color: Color(0xFF64748B), fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: _loading
                        ? const Center(
                            child: CircularProgressIndicator(
                                color: AppColors.gold500),
                          )
                        : _error != null
                            ? Center(
                                child: ElevatedButton(
                                  onPressed: () => _fetchData(page: _page),
                                  child: const Text('إعادة المحاولة'),
                                ),
                              )
                            : _items.isEmpty
                                ? const Center(
                                    child: Text(
                                      'لا توجد مراكز مطابقة للبحث',
                                      style:
                                          TextStyle(color: Color(0xFF64748B)),
                                    ),
                                  )
                                : ListView.builder(
                                    padding: const EdgeInsets.all(14),
                                    itemCount: _items.length + 1,
                                    itemBuilder: (context, index) {
                                      if (index == _items.length) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 12),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              OutlinedButton(
                                                onPressed: _page > 1
                                                    ? () => _fetchData(
                                                        page: _page - 1)
                                                    : null,
                                                child: const Text('السابق'),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 14),
                                                child: Text(
                                                  'صفحة $_page من $_totalPages',
                                                  style: const TextStyle(
                                                      color: AppColors.navy950,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                              ),
                                              OutlinedButton(
                                                onPressed: _page < _totalPages
                                                    ? () => _fetchData(
                                                        page: _page + 1)
                                                    : null,
                                                child: const Text('التالي'),
                                              ),
                                            ],
                                          ),
                                        );
                                      }

                                      final center = _items[index];
                                      final img = ApiService.resolveImageUrl(
                                          center.image);
                                      return InkWell(
                                        onTap: () => _showCenterDetails(center),
                                        borderRadius: BorderRadius.circular(18),
                                        child: Container(
                                          margin:
                                              const EdgeInsets.only(bottom: 12),
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(18),
                                            border: Border.all(
                                              color: AppColors.gold400
                                                  .withValues(alpha: 0.45),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 58,
                                                height: 58,
                                                decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xFFF8FAFC),
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                    color: AppColors.gold400
                                                        .withValues(
                                                            alpha: 0.55),
                                                  ),
                                                ),
                                                clipBehavior: Clip.antiAlias,
                                                child: img.isNotEmpty
                                                    ? Image.network(
                                                        img,
                                                        fit: BoxFit.cover,
                                                        errorBuilder: (_, _, _) =>
                                                            const Icon(
                                                          Icons.local_hospital,
                                                          color:
                                                              AppColors.gold600,
                                                        ),
                                                      )
                                                    : const Icon(
                                                        Icons.local_hospital,
                                                        color:
                                                            AppColors.gold600,
                                                      ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        if (center
                                                            .category.isNotEmpty)
                                                          Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        8,
                                                                    vertical: 2),
                                                            decoration:
                                                                BoxDecoration(
                                                              color: const Color(
                                                                  0xFFF1F5F9),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10),
                                                            ),
                                                            child: Text(
                                                              center.category,
                                                              style: const TextStyle(
                                                                  color: AppColors
                                                                      .navy950,
                                                                  fontSize: 9.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                          ),
                                                        const Spacer(),
                                                        Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal: 8,
                                                                  vertical: 2),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: AppColors
                                                                .navy950,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                          ),
                                                          child: const Text(
                                                            'الأسعار والخصم',
                                                            style: TextStyle(
                                                              color: AppColors
                                                                  .gold300,
                                                              fontSize: 9.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(height: 6),
                                                    Text(
                                                      center.name,
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: const TextStyle(
                                                        color:
                                                            AppColors.navy950,
                                                        fontSize: 13.5,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 2),
                                                    Text(
                                                      '${center.townName} - ${center.regionName}',
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF64748B),
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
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

  Widget _medicalStatBox(String val, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: AppColors.navy900,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: Column(
          children: [
            Text(
              val,
              style: const TextStyle(
                color: AppColors.gold300,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _regionChip(int? regionId, String label) {
    final active = _selectedRegionId == regionId;
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedRegionId = regionId;
            _selectedTownId = null;
          });
          _fetchData(page: 1);
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: active ? AppColors.navy950 : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: active ? AppColors.navy950 : const Color(0xFFE2E8F0),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: active ? Colors.white : AppColors.navy950,
              fontSize: 11.5,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
