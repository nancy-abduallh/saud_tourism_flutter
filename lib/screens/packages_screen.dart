import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/cards.dart';
import 'package_detail_screen.dart';

class PackagesScreen extends StatefulWidget {
  const PackagesScreen({super.key});

  @override
  State<PackagesScreen> createState() => _PackagesScreenState();
}

class _PackagesScreenState extends State<PackagesScreen> {
  bool _loading = true;
  String _selectedCat = 'ALL';
  final TextEditingController _searchCtrl = TextEditingController();
  List<TourismPackage> _packages = [];

  final _categories = const [
    {'key': 'ALL', 'label': 'الكل'},
    {'key': 'LUXURY', 'label': 'فاخرة'},
    {'key': 'VIP', 'label': 'يخوت VIP'},
    {'key': 'UMRAH', 'label': 'عمرة ملكية'},
    {'key': 'DESERT', 'label': 'سفاري ومغامرات'},
  ];

  @override
  void initState() {
    super.initState();
    _fetchPackages();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _fetchPackages() async {
    setState(() => _loading = true);
    try {
      final list = await ApiService.getPackages(
        category: _selectedCat,
        search: _searchCtrl.text,
      );
      if (!mounted) return;
      setState(() {
        _packages = list;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            color: AppColors.navy900,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'الباقات والتجارب السياحية',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _searchCtrl,
                  onSubmitted: (_) => _fetchPackages(),
                  decoration: InputDecoration(
                    hintText: 'ابحث عن باقة أو وجهة...',
                    prefixIcon: const Icon(Icons.search, color: AppColors.gold400),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.arrow_circle_left,
                          color: AppColors.gold400),
                      onPressed: _fetchPackages,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, idx) {
                      final cat = _categories[idx];
                      final active = _selectedCat == cat['key'];
                      return ChoiceChip(
                        label: Text(cat['label']!),
                        selected: active,
                        selectedColor: AppColors.gold500,
                        backgroundColor: AppColors.navy800,
                        labelStyle: TextStyle(
                          color: active ? AppColors.navy950 : Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        onSelected: (_) {
                          setState(() => _selectedCat = cat['key']!);
                          _fetchPackages();
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(color: AppColors.gold500),
                  )
                : RefreshIndicator(
                    onRefresh: _fetchPackages,
                    child: _packages.isEmpty
                        ? ListView(
                            children: const [
                              Padding(
                                padding: EdgeInsets.all(40),
                                child: Center(
                                  child: Text(
                                    'لا توجد باقات مطابقة حالياً',
                                    style: TextStyle(color: AppColors.textMuted),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: _packages.length,
                            itemBuilder: (_, idx) {
                              final pkg = _packages[idx];
                              return PackageCardWidget(
                                pkg: pkg,
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        PackageDetailScreen(pkg: pkg),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
          ),
        ],
      ),
    );
  }
}
