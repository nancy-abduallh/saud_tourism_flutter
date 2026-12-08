import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/hero_slider.dart';
import '../widgets/home_core_sections.dart';
import '../widgets/mobile_search_modal.dart';
import '../widgets/owner_message_section.dart';
import '../widgets/popular_stays_section.dart';
import '../widgets/sa_header.dart';
import '../widgets/sa_ui.dart';
import '../widgets/stats_section.dart';
import '../widgets/trending_destinations_section.dart';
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

  final ScrollController _scroll = ScrollController();
  bool _solidHeader = false;
  final Set<String> _dismissedBanners = {};
  Timer? _livePoll;

  String get _liveStatus =>
      _liveSettings?.status ??
      ((_liveSettings?.isLive ?? false) ? 'LIVE' : 'UPCOMING');

  bool get _bannerVisible {
    final s = _liveSettings;
    return s != null && s.bannerEnabled && !_dismissedBanners.contains(_liveStatus);
  }

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final solid = _scroll.hasClients && _scroll.offset > 40;
      if (solid != _solidHeader) setState(() => _solidHeader = solid);
    });
    _loadAll();
    // Same as the web: refresh the live status every 30 seconds
    _livePoll = Timer.periodic(const Duration(seconds: 30), (_) async {
      try {
        final s = await ApiService.getLiveSettings();
        if (mounted) setState(() => _liveSettings = s);
      } catch (_) {}
    });
  }

  @override
  void dispose() {
    _livePoll?.cancel();
    _scroll.dispose();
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

  @override
  Widget build(BuildContext context) {
    final vis = _sections.visibility;
    final inset = SaHeader.heightFor(context, bannerVisible: _bannerVisible);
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

    return Stack(
      children: [
        Positioned.fill(
          child: _loading
              ? const Center(
                  child: CircularProgressIndicator(color: AppColors.gold500),
                )
              : RefreshIndicator(
                  color: AppColors.gold500,
                  backgroundColor: AppColors.navy900,
                  edgeOffset: inset,
                  onRefresh: _loadAll,
                  child: _error != null
                      ? ListView(
                          padding: EdgeInsets.only(top: inset),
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
                                      style: const TextStyle(color: Colors.white)),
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
                      : RevealScope(
                          controller: _scroll,
                          child: ListView(
                            controller: _scroll,
                            padding: EdgeInsets.zero,
                            children: [
                              if (vis['hero'] != false)
                                HeroSlider(
                                  slides: _heroSlides,
                                  topInset: inset,
                                  onPrimary: widget.onNavigateToPackages,
                                  onConsult: () => _pushScreen(const ContactScreen()),
                                ),
                              if (vis['valueProps'] != false)
                                BookingValuePropsSection(items: _sections.valueProps),
                              if (vis['stayTypes'] != false)
                                StayTypesSection(
                                  items: _sections.stayTypes,
                                  onExplore: widget.onNavigateToPackages,
                                ),
                              if (vis['trendingDestinations'] != false)
                                TrendingDestinationsSection(
                                  onOpen: (_) => widget.onNavigateToPackages(),
                                ),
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
                              if (vis['featuredPackages'] != false)
                                FeaturedPackagesSection(
                                  packages: _packages,
                                  onViewAll: widget.onNavigateToPackages,
                                  onOpen: (p) =>
                                      _pushScreen(PackageDetailScreen(pkg: p)),
                                ),
                              if (vis['popularStays'] != false)
                                PopularStaysSection(
                                  stays: _sections.popularStays,
                                  onExplore: widget.onNavigateToPackages,
                                ),
                              if (vis['vipClubBanner'] != false)
                                VipClubBannerSection(
                                  config: _sections.vipBanner,
                                  onJoinClub: () => _pushScreen(const ClubScreen()),
                                ),
                              if (vis['medicalTourism'] != false)
                                MedicalTourismHomeSection(
                                  destinations: _sections.medicalDestinations,
                                  onOpenMedicalNetwork: widget.onNavigateToMedical,
                                  onOpenClub: () => _pushScreen(const ClubScreen()),
                                ),
                              if (vis['stats'] != false) StatsSection(stats: _stats),
                              if (vis['vipServices'] != false)
                                VipServicesSection(services: _services),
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
                              if (vis['howItWorks'] != false) const WhyAndHowSection(),
                              if (vis['testimonials'] != false)
                                TestimonialsSection(reviews: _reviews),
                              if (vis['ctaBanner'] != false)
                                CtaBannerSection(
                                  onExplore: widget.onNavigateToPackages,
                                  onContact: () => _pushScreen(const ContactScreen()),
                                ),
                              WebFooterSection(
                                branches: _branches,
                                onOpenClub: () => _pushScreen(const ClubScreen()),
                                onOpenLive: () => _pushScreen(const LiveScreen()),
                                onOpenContact: () => _pushScreen(const ContactScreen()),
                                onOpenPolicies: () =>
                                    _pushScreen(const PoliciesScreen()),
                              ),
                            ],
                          ),
                        ),
                ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SaHeader(
            liveSettings: _liveSettings,
            solid: _solidHeader || _loading || _error != null,
            showBanner: _bannerVisible,
            onDismissBanner: () =>
                setState(() => _dismissedBanners.add(_liveStatus)),
            onLiveTap: () => _pushScreen(const LiveScreen()),
            onSearchTap: () {
              MobileSearchModal.show(
                context,
                destinations: _destinations,
                onSearch: ({destination, category}) {
                  widget.onNavigateToPackages();
                },
              );
            },
          ),
        ),
        Positioned(
          right: 10,
          bottom: 16,
          child: ScrollToTopButton(controller: _scroll),
        ),
      ],
    );
  }
}