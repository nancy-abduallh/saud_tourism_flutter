import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'screens/branches_screen.dart';
import 'screens/destinations_screen.dart';
import 'screens/home_screen.dart';
import 'screens/medical_tourism_screen.dart';
import 'screens/packages_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/sa_ui.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
  ));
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
      body: IndexedStack(index: _tabIndex, children: screens),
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

  const _MobileBottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.navy950.withValues(alpha: 0.96),
        border: Border(
          top: BorderSide(color: AppColors.gold500.withValues(alpha: 0.25)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.65),
            blurRadius: 35,
            offset: const Offset(0, -10),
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

  Widget _navItem(int idx, String label, IconData icon, IconData activeIcon) {
    final active = currentIndex == idx;
    return Expanded(
      child: PressScale(
        scale: 0.95,
        onTap: () => onTap(idx),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedScale(
                  scale: active ? 1.1 : 1,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    active ? activeIcon : icon,
                    size: 21,
                    color: active ? AppColors.gold300 : AppColors.slate400,
                    shadows: active
                        ? [
                            Shadow(
                              color: const Color(0xFFF3D37A).withValues(alpha: 0.5),
                              blurRadius: 8,
                            ),
                          ]
                        : null,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  label,
                  style: TextStyle(
                    color: active ? AppColors.gold300 : AppColors.slate400,
                    fontSize: 10,
                    fontWeight: active ? FontWeight.w900 : FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
            Positioned(
              bottom: 4,
              child: AnimatedScale(
                scale: active ? 1 : 0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                child: Container(
                  width: 16,
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: AppGradients.gold,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: AppShadows.gold,
                  ),
                ),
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
      child: PressScale(
        scale: 0.95,
        onTap: () => onTap(2),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              top: -20,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AnimatedScale(
                        scale: active ? 1.05 : 1,
                        duration: const Duration(milliseconds: 300),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: active
                                  ? const [
                                      AppColors.gold300,
                                      AppColors.gold400,
                                      AppColors.amber500,
                                    ]
                                  : const [
                                      AppColors.gold400,
                                      AppColors.amber500,
                                      AppColors.emerald600,
                                    ],
                            ),
                            border: Border.all(
                              color: active
                                  ? AppColors.gold400.withValues(alpha: 0.5)
                                  : AppColors.navy950,
                              width: 4,
                            ),
                            boxShadow: active
                                ? [
                                    BoxShadow(
                                      color: const Color(0xFFF3D37A)
                                          .withValues(alpha: 0.65),
                                      blurRadius: 25,
                                    ),
                                  ]
                                : [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.5),
                                      blurRadius: 20,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                          ),
                          child: const Pulse(
                            child: Icon(
                              Icons.monitor_heart_outlined,
                              color: AppColors.navy950,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                      const Positioned(
                        top: -4,
                        right: -4,
                        child: PingDot(
                          size: 12,
                          color: AppColors.emerald500,
                          pingColor: AppColors.emerald400,
                          borderColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'استشفاء',
                    style: TextStyle(
                      color: AppColors.gold300,
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      shadows: active
                          ? [
                              Shadow(
                                color: const Color(0xFFF3D37A).withValues(alpha: 0.7),
                                blurRadius: 8,
                              ),
                            ]
                          : null,
                    ),
                  ),
                ],
              ),
            ),
            if (active)
              Positioned(
                top: 54,
                child: Container(
                  width: 20,
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: AppGradients.gold,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: AppShadows.gold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}