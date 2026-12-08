import 'package:material_ui/material_ui.dart';
import 'screens/branches_screen.dart';
import 'screens/destinations_screen.dart';
import 'screens/home_screen.dart';
import 'screens/medical_tourism_screen.dart';
import 'screens/packages_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SaudTourismApp());
}

class SaudTourismApp extends StatelessWidget {
  const SaudTourismApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SA للسياحة',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkLuxuryTheme,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tabIndex = 0;

  void _goToTab(int idx) => setState(() => _tabIndex = idx);

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        onNavigateToPackages: () => _goToTab(1),
        onNavigateToMedical: () => _goToTab(2),
        onNavigateToDestinations: () => _goToTab(3),
        onNavigateToBranches: () => _goToTab(4),
      ),
      const PackagesScreen(),
      const MedicalTourismScreen(),
      const DestinationsScreen(),
      const BranchesScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _tabIndex,
        children: screens,
      ),
      bottomNavigationBar: _MobileBottomNav(
        currentIndex: _tabIndex,
        onTap: _goToTab,
      ),
    );
  }
}

class _MobileBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _MobileBottomNav({
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.navy950.withValues(alpha: 0.96),
        border: Border(
          top: BorderSide(
            color: AppColors.gold500.withValues(alpha: 0.25),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.55),
            blurRadius: 24,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            children: [
              _navItem(0, 'الرئيسية', Icons.home_outlined, Icons.home),
              _navItem(1, 'الباقات', Icons.luggage_outlined, Icons.luggage),
              _specialMedicalItem(),
              _navItem(3, 'الوجهات', Icons.explore_outlined, Icons.explore),
              _navItem(4, 'فروعنا', Icons.apartment_outlined, Icons.apartment),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    int idx,
    String label,
    IconData icon,
    IconData activeIcon,
  ) {
    final active = currentIndex == idx;
    return Expanded(
      child: InkWell(
        onTap: () => onTap(idx),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              active ? activeIcon : icon,
              size: 21,
              color: active ? AppColors.gold300 : AppColors.navy300,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                color: active ? AppColors.gold300 : AppColors.navy300,
                fontSize: 10,
                fontWeight: active ? FontWeight.w900 : FontWeight.bold,
              ),
            ),
            const SizedBox(height: 3),
            if (active)
              Container(
                width: 16,
                height: 3,
                decoration: BoxDecoration(
                  color: AppColors.gold400,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _specialMedicalItem() {
    final active = currentIndex == 2;
    return Expanded(
      child: InkWell(
        onTap: () => onTap(2),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              top: -16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: active
                                ? [
                                    AppColors.gold200,
                                    AppColors.gold400,
                                    AppColors.warning,
                                  ]
                                : [
                                    AppColors.gold400,
                                    AppColors.warning,
                                    AppColors.success,
                                  ],
                          ),
                          border: Border.all(
                            color: active
                                ? AppColors.gold300
                                : AppColors.navy950,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.gold400.withValues(alpha: 0.45),
                              blurRadius: 16,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.monitor_heart_outlined,
                          color: AppColors.navy950,
                          size: 23,
                        ),
                      ),
                      Positioned(
                        top: -2,
                        right: -2,
                        child: Container(
                          width: 11,
                          height: 11,
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 1.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'استشفاء',
                    style: TextStyle(
                      color: AppColors.gold300,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
