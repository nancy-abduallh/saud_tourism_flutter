import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class ApiService {
  static const String baseOrigin = 'https://saudtourism.ksaplatforms.com';
  static const String baseUrl = '$baseOrigin/api';
  static const String _tokenKey = 'sa_auth_token';

  static String resolveImageUrl(String? rawUrl) {
    if (rawUrl == null || rawUrl.trim().isEmpty) return '';
    final url = rawUrl.trim();
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return url;
    }
    if (url.startsWith('/')) {
      return '$baseOrigin$url';
    }
    return '$baseOrigin/$url';
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  static Future<Map<String, String>> _headers({bool jsonBody = false}) async {
    final headers = <String, String>{'Accept': 'application/json'};
    if (jsonBody) {
      headers['Content-Type'] = 'application/json';
    }
    final token = await getToken();
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  static dynamic _decodeResponse(http.Response res) {
    final body = utf8.decode(res.bodyBytes);
    final decoded = body.isNotEmpty ? jsonDecode(body) : null;
    if (res.statusCode >= 200 && res.statusCode < 300) {
      return decoded;
    }
    final msg = (decoded is Map && decoded['message'] != null)
        ? decoded['message'].toString()
        : 'خطأ في الاتصال بالخادم (${res.statusCode})';
    throw Exception(msg);
  }

  static Future<List<HeroSlide>> getHeroSlides() async {
    final res = await http.get(
      Uri.parse('$baseUrl/hero'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as List<dynamic>;
    return data.map((e) => HeroSlide.fromJson(e as Map<String, dynamic>)).toList();
  }

  static Future<List<Destination>> getDestinations() async {
    final res = await http.get(
      Uri.parse('$baseUrl/destinations'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as List<dynamic>;
    return data.map((e) => Destination.fromJson(e as Map<String, dynamic>)).toList();
  }

  static Future<List<TourismPackage>> getPackages({
    String? category,
    bool? featured,
    int? limit,
    String? search,
  }) async {
    final params = <String, String>{};
    if (category != null && category != 'ALL') params['category'] = category;
    if (featured == true) params['featured'] = 'true';
    if (limit != null) params['limit'] = limit.toString();
    if (search != null && search.trim().isNotEmpty) {
      params['search'] = search.trim();
    }
    final uri = Uri.parse('$baseUrl/packages').replace(
      queryParameters: params.isEmpty ? null : params,
    );
    final res = await http.get(uri, headers: await _headers());
    final data = _decodeResponse(res) as List<dynamic>;
    return data
        .map((e) => TourismPackage.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<TourismPackage> getPackageBySlug(String slug) async {
    final res = await http.get(
      Uri.parse('$baseUrl/packages/$slug'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return TourismPackage.fromJson(data);
  }

  static Future<List<VipService>> getVipServices() async {
    final res = await http.get(
      Uri.parse('$baseUrl/services'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as List<dynamic>;
    return data.map((e) => VipService.fromJson(e as Map<String, dynamic>)).toList();
  }

  static Future<List<Review>> getReviews() async {
    final res = await http.get(
      Uri.parse('$baseUrl/reviews'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as List<dynamic>;
    return data.map((e) => Review.fromJson(e as Map<String, dynamic>)).toList();
  }

  static Future<PlatformStats> getStats() async {
    final res = await http.get(
      Uri.parse('$baseUrl/stats'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return PlatformStats.fromJson(data);
  }

  static Future<List<Branch>> getBranches() async {
    final res = await http.get(
      Uri.parse('$baseUrl/branches'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as List<dynamic>;
    return data.map((e) => Branch.fromJson(e as Map<String, dynamic>)).toList();
  }

  static Future<SiteSettings> getSettings() async {
    final res = await http.get(
      Uri.parse('$baseUrl/settings'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return SiteSettings.fromJson(data);
  }

  static Future<LiveStreamSettings> getLiveSettings() async {
    final res = await http.get(
      Uri.parse('$baseUrl/live'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return LiveStreamSettings.fromJson(data);
  }

  static Future<LiveApiResponse> getLiveFull() async {
    final res = await http.get(
      Uri.parse('$baseUrl/live'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return LiveApiResponse.fromJson(data);
  }

  static Future<void> postCongratulation({
    required String senderName,
    required String branchOrCity,
    required String message,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/live/congratulations'),
      headers: await _headers(jsonBody: true),
      body: jsonEncode({
        'senderName': senderName,
        'branchOrCity': branchOrCity,
        'message': message,
      }),
    );
    _decodeResponse(res);
  }

  static Future<HomeSectionsData> getHomeSections() async {
    final res = await http.get(
      Uri.parse('$baseUrl/sections'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return HomeSectionsData.fromJson(data);
  }

  static Future<void> submitContact({
    required String name,
    required String email,
    String? phone,
    required String message,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/contact'),
      headers: await _headers(jsonBody: true),
      body: jsonEncode({
        'name': name,
        'email': email,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
        'message': message,
      }),
    );
    _decodeResponse(res);
  }

  static Future<MedicalTourismResponse> getMedicalTourism({
    int? regionId,
    int? townId,
    String? search,
    int page = 1,
    int limit = 25,
  }) async {
    final params = <String, String>{
      'page': page.toString(),
      'limit': limit.toString(),
    };
    if (regionId != null) params['regionId'] = regionId.toString();
    if (townId != null) params['townId'] = townId.toString();
    if (search != null && search.trim().isNotEmpty) {
      params['search'] = search.trim();
    }
    final uri = Uri.parse('$baseUrl/medical-tourism').replace(
      queryParameters: params,
    );
    final res = await http.get(uri, headers: await _headers());
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return MedicalTourismResponse.fromJson(data);
  }

  static Future<Map<String, dynamic>> createBooking({
    required int packageId,
    required String fullName,
    required String email,
    required String phone,
    required String startDate,
    required int guests,
    required bool vipAddon,
    String? notes,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/bookings'),
      headers: await _headers(jsonBody: true),
      body: jsonEncode({
        'packageId': packageId,
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'startDate': startDate,
        'guests': guests,
        'vipAddon': vipAddon,
        if (notes != null && notes.isNotEmpty) 'notes': notes,
      }),
    );
    return _decodeResponse(res) as Map<String, dynamic>;
  }

  static Future<List<Booking>> getMyBookings({String? email}) async {
    final uri = Uri.parse('$baseUrl/bookings/my').replace(
      queryParameters: email != null && email.isNotEmpty ? {'email': email} : null,
    );
    final res = await http.get(uri, headers: await _headers());
    final data = _decodeResponse(res) as List<dynamic>;
    return data.map((e) => Booking.fromJson(e as Map<String, dynamic>)).toList();
  }

  static Future<Booking> lookupBooking(String reference) async {
    final res = await http.get(
      Uri.parse('$baseUrl/bookings/lookup/$reference'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return Booking.fromJson(data);
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: await _headers(jsonBody: true),
      body: jsonEncode({'email': email, 'password': password}),
    );
    final data = _decodeResponse(res) as Map<String, dynamic>;
    if (data['token'] != null) {
      await saveToken(data['token'].toString());
    }
    return data;
  }

  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: await _headers(jsonBody: true),
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    final data = _decodeResponse(res) as Map<String, dynamic>;
    if (data['token'] != null) {
      await saveToken(data['token'].toString());
    }
    return data;
  }

  static Future<AppUser> getMe() async {
    final res = await http.get(
      Uri.parse('$baseUrl/auth/me'),
      headers: await _headers(),
    );
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return AppUser.fromJson(data['user'] as Map<String, dynamic>);
  }
}
