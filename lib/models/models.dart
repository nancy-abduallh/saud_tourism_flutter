class HeroSlide {
  final int id;
  final String title;
  final String? titleEn;
  final String? subtitle;
  final String image;
  final String ctaText;
  final String ctaLink;

  HeroSlide({
    required this.id,
    required this.title,
    this.titleEn,
    this.subtitle,
    required this.image,
    required this.ctaText,
    required this.ctaLink,
  });

  factory HeroSlide.fromJson(Map<String, dynamic> json) {
    return HeroSlide(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? '',
      titleEn: json['titleEn']?.toString(),
      subtitle: json['subtitle']?.toString(),
      image: json['image']?.toString() ?? '',
      ctaText: json['ctaText']?.toString() ?? 'استكشف الآن',
      ctaLink: json['ctaLink']?.toString() ?? '/packages',
    );
  }
}

class Destination {
  final int id;
  final String slug;
  final String name;
  final String? nameEn;
  final String tagline;
  final String description;
  final String image;
  final List<TourismPackage> packages;

  Destination({
    required this.id,
    required this.slug,
    required this.name,
    this.nameEn,
    required this.tagline,
    required this.description,
    required this.image,
    this.packages = const [],
  });

  factory Destination.fromJson(Map<String, dynamic> json) {
    final rawPackages = json['packages'] as List<dynamic>?;
    return Destination(
      id: (json['id'] as num?)?.toInt() ?? 0,
      slug: json['slug']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      nameEn: json['nameEn']?.toString(),
      tagline: json['tagline']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      packages: rawPackages
              ?.map((e) => TourismPackage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );
  }
}

class PackageInclusion {
  final int id;
  final String text;

  PackageInclusion({required this.id, required this.text});

  factory PackageInclusion.fromJson(Map<String, dynamic> json) {
    return PackageInclusion(
      id: (json['id'] as num?)?.toInt() ?? 0,
      text: json['text']?.toString() ?? '',
    );
  }
}

class ItineraryDay {
  final int id;
  final int dayNumber;
  final String title;
  final String description;

  ItineraryDay({
    required this.id,
    required this.dayNumber,
    required this.title,
    required this.description,
  });

  factory ItineraryDay.fromJson(Map<String, dynamic> json) {
    return ItineraryDay(
      id: (json['id'] as num?)?.toInt() ?? 0,
      dayNumber: (json['dayNumber'] as num?)?.toInt() ?? 1,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
    );
  }
}

class TourismPackage {
  final int id;
  final String slug;
  final String title;
  final String? titleEn;
  final String summary;
  final String description;
  final int destinationId;
  final String category;
  final double priceSar;
  final int days;
  final int nights;
  final double rating;
  final int maxGuests;
  final String coverImage;
  final bool isFeatured;
  final String? destinationName;
  final List<String> galleryImages;
  final List<PackageInclusion> inclusions;
  final List<ItineraryDay> itinerary;

  TourismPackage({
    required this.id,
    required this.slug,
    required this.title,
    this.titleEn,
    required this.summary,
    required this.description,
    required this.destinationId,
    required this.category,
    required this.priceSar,
    required this.days,
    required this.nights,
    required this.rating,
    required this.maxGuests,
    required this.coverImage,
    required this.isFeatured,
    this.destinationName,
    this.galleryImages = const [],
    this.inclusions = const [],
    this.itinerary = const [],
  });

  factory TourismPackage.fromJson(Map<String, dynamic> json) {
    final rawImages = json['images'] as List<dynamic>?;
    final rawInclusions = json['inclusions'] as List<dynamic>?;
    final rawItinerary = json['itinerary'] as List<dynamic>?;
    final dest = json['destination'] as Map<String, dynamic>?;

    return TourismPackage(
      id: (json['id'] as num?)?.toInt() ?? 0,
      slug: json['slug']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      titleEn: json['titleEn']?.toString(),
      summary: json['summary']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      destinationId: (json['destinationId'] as num?)?.toInt() ?? 0,
      category: json['category']?.toString() ?? 'LUXURY',
      priceSar: (json['priceSar'] as num?)?.toDouble() ?? 0,
      days: (json['days'] as num?)?.toInt() ?? 1,
      nights: (json['nights'] as num?)?.toInt() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 5.0,
      maxGuests: (json['maxGuests'] as num?)?.toInt() ?? 6,
      coverImage: json['coverImage']?.toString() ?? '',
      isFeatured: json['isFeatured'] == true,
      destinationName: dest?['name']?.toString(),
      galleryImages: rawImages
              ?.map((e) => (e as Map<String, dynamic>)['url']?.toString() ?? '')
              .where((u) => u.isNotEmpty)
              .toList() ??
          const [],
      inclusions: rawInclusions
              ?.map((e) => PackageInclusion.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      itinerary: rawItinerary
              ?.map((e) => ItineraryDay.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );
  }
}

class VipService {
  final int id;
  final String title;
  final String description;
  final String icon;

  VipService({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });

  factory VipService.fromJson(Map<String, dynamic> json) {
    return VipService(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      icon: json['icon']?.toString() ?? 'sparkles',
    );
  }
}

class Review {
  final int id;
  final String name;
  final String? location;
  final int rating;
  final String comment;

  Review({
    required this.id,
    required this.name,
    this.location,
    required this.rating,
    required this.comment,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
      location: json['location']?.toString(),
      rating: (json['rating'] as num?)?.toInt() ?? 5,
      comment: json['comment']?.toString() ?? '',
    );
  }
}

class PlatformStats {
  final int happyGuests;
  final int exclusiveExperiences;
  final double averageRating;
  final String vipConcierge;

  PlatformStats({
    required this.happyGuests,
    required this.exclusiveExperiences,
    required this.averageRating,
    required this.vipConcierge,
  });

  factory PlatformStats.fromJson(Map<String, dynamic> json) {
    return PlatformStats(
      happyGuests: (json['happyGuests'] as num?)?.toInt() ?? 0,
      exclusiveExperiences: (json['exclusiveExperiences'] as num?)?.toInt() ?? 0,
      averageRating: (json['averageRating'] as num?)?.toDouble() ?? 4.9,
      vipConcierge: json['vipConcierge']?.toString() ?? '24/7',
    );
  }
}

class Branch {
  final int id;
  final String name;
  final String city;
  final String region;
  final String? address;
  final String? phone;
  final String? whatsapp;
  final String? workingHours;
  final bool isMain;

  Branch({
    required this.id,
    required this.name,
    required this.city,
    required this.region,
    this.address,
    this.phone,
    this.whatsapp,
    this.workingHours,
    this.isMain = false,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
      region: json['region']?.toString() ?? '',
      address: json['address']?.toString(),
      phone: json['phone']?.toString(),
      whatsapp: json['whatsapp']?.toString(),
      workingHours: json['workingHours']?.toString(),
      isMain: json['isMain'] == true,
    );
  }
}

class SiteSettings {
  final String ownerName;
  final String ownerTitle;
  final String ownerMessage;
  final String? ownerImage;
  final String? whatsappNumber;
  final String? phone;
  final String? email;

  SiteSettings({
    this.ownerName = 'سعود الشمري',
    this.ownerTitle = 'المالك',
    this.ownerMessage = '',
    this.ownerImage,
    this.whatsappNumber,
    this.phone,
    this.email,
  });

  factory SiteSettings.fromJson(Map<String, dynamic> json) {
    return SiteSettings(
      ownerName: json['ownerName']?.toString().isNotEmpty == true
          ? json['ownerName'].toString()
          : 'سعود الشمري',
      ownerTitle: json['ownerTitle']?.toString().isNotEmpty == true
          ? json['ownerTitle'].toString()
          : 'المالك',
      ownerMessage: json['ownerMessage']?.toString() ?? '',
      ownerImage: json['ownerImage']?.toString(),
      whatsappNumber: json['whatsappNumber']?.toString(),
      phone: json['phone']?.toString(),
      email: json['email']?.toString(),
    );
  }
}

class LiveStreamSettings {
  final String status; // UPCOMING, LIVE, ENDED
  final bool isLive;
  final String title;
  final String subtitle;
  final bool bannerEnabled;
  final String? bannerText;

  LiveStreamSettings({
    required this.status,
    required this.isLive,
    required this.title,
    required this.subtitle,
    this.bannerEnabled = true,
    this.bannerText,
  });

  factory LiveStreamSettings.fromJson(Map<String, dynamic> json) {
    final s = json['settings'] is Map<String, dynamic>
        ? json['settings'] as Map<String, dynamic>
        : json;
    return LiveStreamSettings(
      status: s['status']?.toString() ?? 'UPCOMING',
      isLive: s['isLive'] == true,
      title: s['title']?.toString() ?? '',
      subtitle: s['subtitle']?.toString() ?? '',
      bannerEnabled: s['bannerEnabled'] != false,
      bannerText: s['bannerText']?.toString(),
    );
  }
}

class MedicalDiscountItem {
  final String label;
  final String value;

  MedicalDiscountItem({required this.label, required this.value});

  factory MedicalDiscountItem.fromJson(Map<String, dynamic> json) {
    return MedicalDiscountItem(
      label: json['label']?.toString() ?? '',
      value: json['value']?.toString() ?? '',
    );
  }
}

class MedicalCenter {
  final String id;
  final String name;
  final String category;
  final String image;
  final bool gift;
  final int townId;
  final String townName;
  final int regionId;
  final String regionName;
  final String? phone;
  final String? mobile;
  final String? address;
  final String? website;
  final String? mapUrl;
  final List<MedicalDiscountItem> discounts;

  MedicalCenter({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.gift,
    required this.townId,
    required this.townName,
    required this.regionId,
    required this.regionName,
    this.phone,
    this.mobile,
    this.address,
    this.website,
    this.mapUrl,
    this.discounts = const [],
  });

  factory MedicalCenter.fromJson(Map<String, dynamic> json) {
    final rawDiscounts = json['discounts'] as List<dynamic>?;
    return MedicalCenter(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      gift: json['gift'] == true || json['gift'] == 1,
      townId: (json['townId'] as num?)?.toInt() ?? 0,
      townName: json['townName']?.toString() ?? '',
      regionId: (json['regionId'] as num?)?.toInt() ?? 0,
      regionName: json['regionName']?.toString() ?? '',
      phone: json['phone']?.toString(),
      mobile: json['mobile']?.toString(),
      address: json['address']?.toString(),
      website: json['website']?.toString(),
      mapUrl: json['mapUrl']?.toString(),
      discounts: rawDiscounts
              ?.map((e) => MedicalDiscountItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );
  }
}

class MedicalRegion {
  final int id;
  final String name;

  MedicalRegion({required this.id, required this.name});

  factory MedicalRegion.fromJson(Map<String, dynamic> json) {
    return MedicalRegion(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }
}

class MedicalTown {
  final int id;
  final String name;
  final int regionId;

  MedicalTown({required this.id, required this.name, required this.regionId});

  factory MedicalTown.fromJson(Map<String, dynamic> json) {
    return MedicalTown(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
      regionId: (json['regionId'] as num?)?.toInt() ?? 0,
    );
  }
}

class MedicalTourismResponse {
  final List<MedicalCenter> items;
  final int total;
  final int page;
  final int totalPages;
  final List<MedicalRegion> regions;
  final List<MedicalTown> towns;
  final int totalCenters;

  MedicalTourismResponse({
    required this.items,
    required this.total,
    required this.page,
    required this.totalPages,
    required this.regions,
    required this.towns,
    required this.totalCenters,
  });

  factory MedicalTourismResponse.fromJson(Map<String, dynamic> json) {
    final stats = json['stats'] as Map<String, dynamic>?;
    final regionsList = (json['regions'] as List<dynamic>?)
            ?.map((e) => MedicalRegion.fromJson(e as Map<String, dynamic>))
            .toList() ??
        const <MedicalRegion>[];
    final regionMap = {for (final r in regionsList) r.id: r.name};

    final rawTowns = (json['towns'] as List<dynamic>?) ?? const [];
    final townsList = rawTowns
        .map((e) => MedicalTown.fromJson(e as Map<String, dynamic>))
        .toList();

    var itemsList = (json['items'] as List<dynamic>?)
            ?.map((e) => MedicalCenter.fromJson(e as Map<String, dynamic>))
            .toList() ??
        <MedicalCenter>[];

    // Live API format: towns[] contains nested centers[], and details{} is keyed by center id
    if (itemsList.isEmpty && rawTowns.isNotEmpty) {
      final details = (json['details'] as Map<String, dynamic>?) ?? const {};
      final flattened = <MedicalCenter>[];
      for (final t in rawTowns) {
        if (t is! Map<String, dynamic>) continue;
        final townId = (t['id'] as num?)?.toInt() ?? 0;
        final townName = t['name']?.toString() ?? '';
        final regionId = (t['regionId'] as num?)?.toInt() ?? 0;
        final regionName = regionMap[regionId] ?? '';
        final centers = (t['centers'] as List<dynamic>?) ?? const [];
        for (final c in centers) {
          if (c is! Map<String, dynamic>) continue;
          final id = c['id']?.toString() ?? '';
          final detail = details[id] as Map<String, dynamic>?;
          final merged = <String, dynamic>{
            ...c,
            ...?detail,
            'townId': townId,
            'townName': townName,
            'regionId': regionId,
            'regionName': regionName,
          };
          flattened.add(MedicalCenter.fromJson(merged));
        }
      }
      itemsList = flattened;
    }

    final total = (json['total'] as num?)?.toInt() ?? itemsList.length;
    final totalCenters =
        (stats?['totalCenters'] as num?)?.toInt() ?? itemsList.length;

    return MedicalTourismResponse(
      items: itemsList,
      total: total,
      page: (json['page'] as num?)?.toInt() ?? 1,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 1,
      regions: regionsList,
      towns: townsList,
      totalCenters: totalCenters,
    );
  }
}

class Booking {
  final int id;
  final String reference;
  final int packageId;
  final String fullName;
  final String email;
  final String phone;
  final String startDate;
  final int guests;
  final bool vipAddon;
  final double totalSar;
  final String status;
  final String? packageTitle;

  Booking({
    required this.id,
    required this.reference,
    required this.packageId,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.startDate,
    required this.guests,
    required this.vipAddon,
    required this.totalSar,
    required this.status,
    this.packageTitle,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    final pkg = json['package'] as Map<String, dynamic>?;
    return Booking(
      id: (json['id'] as num?)?.toInt() ?? 0,
      reference: json['reference']?.toString() ?? '',
      packageId: (json['packageId'] as num?)?.toInt() ?? 0,
      fullName: json['fullName']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      startDate: json['startDate']?.toString() ?? '',
      guests: (json['guests'] as num?)?.toInt() ?? 1,
      vipAddon: json['vipAddon'] == true,
      totalSar: (json['totalSar'] as num?)?.toDouble() ?? 0,
      status: json['status']?.toString() ?? 'PENDING',
      packageTitle: pkg?['title']?.toString(),
    );
  }
}

class LiveAgendaItem {
  final int id;
  final String time;
  final String title;
  final String description;

  LiveAgendaItem({
    required this.id,
    required this.time,
    required this.title,
    required this.description,
  });

  factory LiveAgendaItem.fromJson(Map<String, dynamic> json) {
    return LiveAgendaItem(
      id: (json['id'] as num?)?.toInt() ?? 0,
      time: json['time']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
    );
  }
}

class LiveCongratulation {
  final int id;
  final String senderName;
  final String branchOrCity;
  final String message;

  LiveCongratulation({
    required this.id,
    required this.senderName,
    required this.branchOrCity,
    required this.message,
  });

  factory LiveCongratulation.fromJson(Map<String, dynamic> json) {
    return LiveCongratulation(
      id: (json['id'] as num?)?.toInt() ?? 0,
      senderName: json['senderName']?.toString() ?? '',
      branchOrCity: json['branchOrCity']?.toString() ?? '',
      message: json['message']?.toString() ?? '',
    );
  }
}

class LiveApiResponse {
  final LiveStreamSettings settings;
  final List<LiveAgendaItem> agenda;
  final List<LiveCongratulation> congratulations;

  LiveApiResponse({
    required this.settings,
    this.agenda = const [],
    this.congratulations = const [],
  });

  factory LiveApiResponse.fromJson(Map<String, dynamic> json) {
    return LiveApiResponse(
      settings: LiveStreamSettings.fromJson(json),
      agenda: (json['agenda'] as List<dynamic>?)
              ?.map((e) => LiveAgendaItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      congratulations: (json['congratulations'] as List<dynamic>?)
              ?.map((e) =>
                  LiveCongratulation.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );
  }
}

class HomeSectionsData {
  final Map<String, bool> visibility;
  final List<Map<String, dynamic>> valueProps;
  final List<Map<String, dynamic>> stayTypes;
  final List<Map<String, dynamic>> exploreCities;
  final List<Map<String, dynamic>> weekendDeals;
  final List<Map<String, dynamic>> popularStays;
  final List<Map<String, dynamic>> tripPlanner;
  final List<Map<String, dynamic>> travelRoutes;
  final Map<String, dynamic> vipBanner;
  final List<Map<String, dynamic>> medicalDestinations;
  final Map<String, dynamic> medicalHero;

  HomeSectionsData({
    this.visibility = const {},
    this.valueProps = const [],
    this.stayTypes = const [],
    this.exploreCities = const [],
    this.weekendDeals = const [],
    this.popularStays = const [],
    this.tripPlanner = const [],
    this.travelRoutes = const [],
    this.vipBanner = const {},
    this.medicalDestinations = const [],
    this.medicalHero = const {},
  });

  factory HomeSectionsData.fromJson(Map<String, dynamic> json) {
    List<Map<String, dynamic>> listOfMaps(dynamic v) {
      if (v is List) {
        return v.whereType<Map<String, dynamic>>().toList();
      }
      return const [];
    }

    final vis = <String, bool>{};
    if (json['visibility'] is Map) {
      (json['visibility'] as Map).forEach((k, v) {
        vis[k.toString()] = v != false;
      });
    }

    return HomeSectionsData(
      visibility: vis,
      valueProps: listOfMaps(json['valueProps']),
      stayTypes: listOfMaps(json['stayTypes']),
      exploreCities: listOfMaps(json['exploreCities']),
      weekendDeals: listOfMaps(json['weekendDeals']),
      popularStays: listOfMaps(json['popularStays']),
      tripPlanner: listOfMaps(json['tripPlanner']),
      travelRoutes: listOfMaps(json['travelRoutes']),
      vipBanner: json['vipBanner'] is Map<String, dynamic>
          ? json['vipBanner'] as Map<String, dynamic>
          : const {},
      medicalDestinations: listOfMaps(json['medicalDestinations']),
      medicalHero: json['medicalHero'] is Map<String, dynamic>
          ? json['medicalHero'] as Map<String, dynamic>
          : const {},
    );
  }
}

class AppUser {
  final int id;
  final String name;
  final String email;
  final String role;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      role: json['role']?.toString() ?? 'USER',
    );
  }
}
