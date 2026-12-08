import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/cards.dart';
import '../widgets/mobile_search_modal.dart';
import '../widgets/owner_message_section.dart';
import '../widgets/sa_header.dart';
import '../widgets/web_home_sections.dart';
import 'club_screen.dart';
import 'contact_screen.dart';
import 'live_screen.dart';
import 'package_detail_screen.dart';
import 'policies_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onNavigateToPackages;
  final VoidCallback onNavigateToDestinations;
  final VoidCallback onNavigateToMedical;
  final VoidCallback onNavigateToBranches;

  const HomeScreen({
    super.key,
    required this.onNavigateToPackages,
    required this.onNavigateToDestinations,
    required this.onNavigateToMedical,
    required this.onNavigateToBranches,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _loading = true;
  String? _error;

  LiveStreamSettings? _liveSettings;
  List<HeroSlide> _heroSlides = [];
  List<Destination> _destinations = [];
  List<TourismPackage> _packages = [];
  List<VipService> _services = [];
  List<Review> _reviews = [];
  List<Branch> _branches = [];
  SiteSettings? _settings;
  PlatformStats? _stats;
  HomeSectionsData _sections = HomeSectionsData();

  final PageController _heroController = PageController();
  int _heroPage = 0;
  final PageController _reviewController = PageController();
  int _reviewPage = 0;
  Timer? _heroTimer;

  @override
  void initState() {
    super.initState();
    _loadAll();
    _heroTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || _heroSlides.length <= 1 || !_heroController.hasClients) {
        return;
      }
      final next = (_heroPage + 1) % _heroSlides.length;
      _heroController.animateToPage(
        next,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _heroTimer?.cancel();
    _heroController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        ApiService.getLiveSettings().catchError((_) => LiveStreamSettings(
              status: 'UPCOMING',
              isLive: false,
              title: '',
              subtitle: '',
            )),
        ApiService.getHeroSlides().catchError((_) => <HeroSlide>[]),
        ApiService.getDestinations().catchError((_) => <Destination>[]),
        ApiService.getPackages(featured: true, limit: 8)
            .catchError((_) => <TourismPackage>[]),
        ApiService.getVipServices().catchError((_) => <VipService>[]),
        ApiService.getReviews().catchError((_) => <Review>[]),
        ApiService.getSettings().catchError((_) => SiteSettings()),
        ApiService.getStats().catchError(
          (_) => PlatformStats(
            happyGuests: 12500,
            exclusiveExperiences: 85,
            averageRating: 4.9,
            vipConcierge: '24/7',
          ),
        ),
        ApiService.getBranches().catchError((_) => <Branch>[]),
        ApiService.getHomeSections().catchError((_) => HomeSectionsData()),
      ]);

      if (!mounted) return;
      setState(() {
        _liveSettings = results[0] as LiveStreamSettings;
        _heroSlides = results[1] as List<HeroSlide>;
        _destinations = results[2] as List<Destination>;
        _packages = results[3] as List<TourismPackage>;
        _services = results[4] as List<VipService>;
        _reviews = results[5] as List<Review>;
        _settings = results[6] as SiteSettings;
        _stats = results[7] as PlatformStats;
        _branches = results[8] as List<Branch>;
        _sections = results[9] as HomeSectionsData;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  void _pushScreen(Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  IconData _vipIcon(String icon) {
    switch (icon) {
      case 'plane':
        return Icons.flight_takeoff;
      case 'ship':
        return Icons.directions_boat_outlined;
      case 'concierge':
        return Icons.notifications_active_outlined;
      case 'guide':
        return Icons.explore_outlined;
      case 'car':
        return Icons.directions_car_outlined;
      case 'spa':
        return Icons.spa_outlined;
      default:
        return Icons.auto_awesome;
    }
  }

  @override
  Widget build(BuildContext context) {
    final vis = _sections.visibility;
    final marqueeItems = [
      ..._destinations.map((d) => d.name),
      'جبل طويق',
      'عمرة ملكية',
      'سفاري فاخر',
      'أنشطة هايكنج',
      'يخوت خاصة',
      'طيران خاص',
      'تخييم ملكي',
    ];

    return SafeArea(
      child: Column(
        children: [
          SaHeader(
            liveSettings: _liveSettings,
            onSearchTap: () {
              MobileSearchModal.show(
                context,
                destinations: _destinations,
                onSearch: ({destination, category}) {
                  widget.onNavigateToPackages();
                },
              );
            },
            onLiveTap: () => _pushScreen(const LiveScreen()),
          ),
          Expanded(
            child: RefreshIndicator(
              color: AppColors.gold500,
              backgroundColor: AppColors.navy900,
              onRefresh: _loadAll,
              child: _loading
                  ? const Center(
                      child:
                          CircularProgressIndicator(color: AppColors.gold500),
                    )
                  : _error != null
                      ? ListView(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                children: [
                                  const Icon(Icons.wifi_off,
                                      size: 48, color: AppColors.gold400),
                                  const SizedBox(height: 12),
                                  Text(_error!,
                                      textAlign: TextAlign.center,
                                      style:
                                          const TextStyle(color: Colors.white)),
                                  const SizedBox(height: 14),
                                  ElevatedButton(
                                    onPressed: _loadAll,
                                    child: const Text('إعادة المحاولة'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      : ListView(
                          padding: const EdgeInsets.only(bottom: 16),
                          children: [
                            if (vis['hero'] != false && _heroSlides.isNotEmpty)
                              _buildHeroSlider(),
                            if (vis['valueProps'] != false)
                              BookingValuePropsSection(
                                  items: _sections.valueProps),
                            if (vis['stayTypes'] != false)
                              StayTypesSection(
                                items: _sections.stayTypes,
                                onExplore: widget.onNavigateToPackages,
                              ),
                            if (_destinations.isNotEmpty)
                              _buildDestinationsSection(),
                            if (vis['exploreCities'] != false)
                              ExploreCitiesSection(
                                items: _sections.exploreCities,
                                onExplore: widget.onNavigateToPackages,
                              ),
                            if (vis['marquee'] != false)
                              MarqueeStrip(items: marqueeItems),
                            if (vis['quickTripPlanner'] != false)
                              QuickTripPlannerSection(
                                categories: _sections.tripPlanner,
                                onExplore: widget.onNavigateToPackages,
                              ),
                            if (vis['weekendDeals'] != false)
                              WeekendDealsSection(
                                deals: _sections.weekendDeals,
                                onExplore: widget.onNavigateToPackages,
                              ),
                            if (vis['featuredPackages'] != false &&
                                _packages.isNotEmpty)
                              _buildPackagesSection(),
                            if (vis['vipClubBanner'] != false)
                              VipClubBannerSection(
                                config: _sections.vipBanner,
                                onJoinClub: () =>
                                    _pushScreen(const ClubScreen()),
                              ),
                            if (vis['medicalTourism'] != false)
                              MedicalTourismHomeSection(
                                destinations: _sections.medicalDestinations,
                                onOpenMedicalNetwork:
                                    widget.onNavigateToMedical,
                                onOpenClub: () =>
                                    _pushScreen(const ClubScreen()),
                              ),
                            if (vis['stats'] != false && _stats != null)
                              _buildStatsStrip(_stats!),
                            if (vis['vipServices'] != false &&
                                _services.isNotEmpty)
                              _buildVipServicesSection(),
                            if (vis['ownerMessage'] != false)
                              OwnerMessageSection(
                                settings: _settings,
                                onExplorePackages: widget.onNavigateToPackages,
                                onViewBranches: widget.onNavigateToBranches,
                              ),
                            if (vis['branches'] != false)
                              BranchesHomeSection(
                                branches: _branches,
                                onViewAll: widget.onNavigateToBranches,
                              ),
                            if (vis['travelRoutes'] != false)
                              TravelRoutesSection(
                                routes: _sections.travelRoutes,
                                onExplore: widget.onNavigateToPackages,
                              ),
                            if (vis['paymentPartners'] != false)
                              const PaymentPartnersSection(),
                            if (vis['whyUs'] != false) const WhyUsSection(),
                            if (vis['howItWorks'] != false)
                              const WhyAndHowSection(),
                            if (vis['testimonials'] != false &&
                                _reviews.isNotEmpty)
                              _buildReviewsSection(),
                            if (vis['ctaBanner'] != false)
                              CtaBannerSection(
                                onExplore: widget.onNavigateToPackages,
                                onContact: () =>
                                    _pushScreen(const ContactScreen()),
                              ),
                            WebFooterSection(
                              branches: _branches,
                              onOpenClub: () => _pushScreen(const ClubScreen()),
                              onOpenLive: () => _pushScreen(const LiveScreen()),
                              onOpenContact: () =>
                                  _pushScreen(const ContactScreen()),
                              onOpenPolicies: () =>
                                  _pushScreen(const PoliciesScreen()),
                            ),
                          ],
                        ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSlider() {
    final total = _heroSlides.length;
    final currentStr = (_heroPage + 1).toString().padLeft(2, '0');
    final totalStr = total.toString().padLeft(2, '0');

    return Column(
      children: [
        SizedBox(
          height: 310,
          child: PageView.builder(
            controller: _heroController,
            itemCount: total,
            onPageChanged: (idx) => setState(() => _heroPage = idx),
            itemBuilder: (context, index) {
              final slide = _heroSlides[index];
              final imgUrl = ApiService.resolveImageUrl(slide.image);
              return Stack(
                fit: StackFit.expand,
                children: [
                  if (imgUrl.isNotEmpty)
                    Image.network(
                      imgUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          Container(color: AppColors.navy900),
                    ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.navy950.withValues(alpha: 0.35),
                          AppColors.navy950.withValues(alpha: 0.94),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          slide.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            height: 1.25,
                          ),
                        ),
                        if (slide.subtitle != null &&
                            slide.subtitle!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              slide.subtitle!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12,
                                height: 1.5,
                              ),
                            ),
                          ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: widget.onNavigateToPackages,
                                child: Text(slide.ctaText),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.gold300,
                                  side: BorderSide(
                                    color: AppColors.gold400
                                        .withValues(alpha: 0.65),
                                  ),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () =>
                                    _pushScreen(const ContactScreen()),
                                child: const Text('استشارة خاصة',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        Container(
          color: AppColors.navy950,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$currentStr / $totalStr',
                style: const TextStyle(
                  color: AppColors.gold300,
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Row(
                children: List.generate(total, (i) {
                  final active = i == _heroPage;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: active ? 22 : 8,
                    height: 6,
                    decoration: BoxDecoration(
                      color: active ? AppColors.gold500 : AppColors.navy600,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                }),
              ),
              Row(
                children: [
                  _heroArrowBtn(Icons.chevron_right, () {
                    final prev = (_heroPage - 1 + total) % total;
                    _heroController.animateToPage(prev,
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeInOut);
                  }),
                  const SizedBox(width: 8),
                  _heroArrowBtn(Icons.chevron_left, () {
                    final next = (_heroPage + 1) % total;
                    _heroController.animateToPage(next,
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeInOut);
                  }),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _heroArrowBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.navy900,
          border: Border.all(color: AppColors.gold400.withValues(alpha: 0.45)),
        ),
        child: Icon(icon, color: AppColors.gold300, size: 18),
      ),
    );
  }

  Widget _buildStatsStrip(PlatformStats stats) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
      color: AppColors.navy950,
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 18,
        childAspectRatio: 1.9,
        children: [
          _statItem(
            _branches.isNotEmpty ? '${_branches.length}' : '13',
            'فرعاً ومكتباً بالمملكة',
          ),
          _statItem('+${stats.exclusiveExperiences}', 'وجهات وتجارب حصرية'),
          _statItem('${stats.averageRating}', 'متوسط تقييم الضيوف'),
          _statItem(stats.vipConcierge, 'دعم وكونسيرج ميداني'),
        ],
      ),
    );
  }

  Widget _statItem(String val, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          val,
          style: const TextStyle(
            color: AppColors.gold300,
            fontSize: 28,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildDestinationsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'وجهاتنا الملكية',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: widget.onNavigateToDestinations,
                child: const Text(
                  'عرض الكل',
                  style: TextStyle(color: AppColors.gold400),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 265,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _destinations.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final dest = _destinations[index];
              return DestinationCardWidget(
                destination: dest,
                onTap: widget.onNavigateToDestinations,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPackagesSection() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CURATED LUXURY PACKAGES',
            style: TextStyle(
              color: AppColors.gold600,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.8,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'باقات وتجارب سياحية استثنائية',
                  style: TextStyle(
                    color: AppColors.navy950,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              TextButton(
                onPressed: widget.onNavigateToPackages,
                child: const Text(
                  'عرض جميع الباقات',
                  style: TextStyle(
                    color: AppColors.gold600,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ..._packages.map(
            (pkg) => PackageCardWidget(
              pkg: pkg,
              onTap: () => _pushScreen(PackageDetailScreen(pkg: pkg)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVipServicesSection() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
      child: Column(
        children: [
          const Text(
            'BESPOKE VIP TRAVEL SERVICES',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.gold600,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 2.0,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'خدمات سفر VIP حسب الطلب',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.navy950,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _services.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, index) {
              final svc = _services[index];
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppColors.gold400.withValues(alpha: 0.45),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.navy900,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.gold500.withValues(alpha: 0.45),
                        ),
                      ),
                      child: Icon(
                        _vipIcon(svc.icon),
                        color: AppColors.gold400,
                        size: 22,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      svc.title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.navy950,
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      svc.description,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildReviewsSection() {
    final total = _reviews.length;
    return Container(
      color: AppColors.navy950,
      padding: const EdgeInsets.fromLTRB(16, 26, 16, 22),
      child: Column(
        children: [
          const Text(
            'انطباعات ضيوفنا',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: 48, child: Divider(color: AppColors.gold400)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text('◆', style: TextStyle(color: AppColors.gold500)),
              ),
              SizedBox(width: 48, child: Divider(color: AppColors.gold400)),
            ],
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 235,
            child: PageView.builder(
              controller: _reviewController,
              itemCount: total,
              onPageChanged: (idx) => setState(() => _reviewPage = idx),
              itemBuilder: (context, index) {
                final rev = _reviews[index];
                return Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.topCenter,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 18),
                      padding: const EdgeInsets.fromLTRB(20, 32, 20, 18),
                      decoration: BoxDecoration(
                        color: AppColors.navy900,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: AppColors.gold500.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              rev.rating.clamp(1, 5),
                              (_) => const Icon(Icons.star,
                                  size: 16, color: AppColors.gold400),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Expanded(
                            child: Center(
                              child: Text(
                                rev.comment,
                                textAlign: TextAlign.center,
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13.5,
                                  height: 1.6,
                                ),
                              ),
                            ),
                          ),
                          Text(
                            rev.name,
                            style: const TextStyle(
                              color: AppColors.gold300,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (rev.location != null && rev.location!.isNotEmpty)
                            Text(
                              rev.location!,
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 11,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xFFF3D37A), Color(0xFFC9A24B)],
                        ),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        '”',
                        style: TextStyle(
                          color: AppColors.navy950,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _heroArrowBtn(Icons.chevron_right, () {
                final prev = (_reviewPage - 1 + total) % total;
                _reviewController.animateToPage(prev,
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeInOut);
              }),
              const SizedBox(width: 14),
              Row(
                children: List.generate(total.clamp(0, 6), (i) {
                  final active = i == _reviewPage;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: active ? 22 : 7,
                    height: 6,
                    decoration: BoxDecoration(
                      color: active ? AppColors.gold500 : AppColors.navy600,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                }),
              ),
              const SizedBox(width: 14),
              _heroArrowBtn(Icons.chevron_left, () {
                final next = (_reviewPage + 1) % total;
                _reviewController.animateToPage(next,
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeInOut);
              }),
            ],
          ),
        ],
      ),
    );
  }
}
