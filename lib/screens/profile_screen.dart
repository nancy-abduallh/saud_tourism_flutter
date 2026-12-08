import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  AppUser? _user;
  bool _loading = true;
  bool _isLoginMode = true;
  List<Booking> _bookings = [];
  List<Branch> _branches = [];

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _refCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initSession();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _refCtrl.dispose();
    super.dispose();
  }

  Future<void> _initSession() async {
    setState(() => _loading = true);
    try {
      final token = await ApiService.getToken();
      if (token != null && token.isNotEmpty) {
        final user = await ApiService.getMe();
        final bookings =
            await ApiService.getMyBookings().catchError((_) => <Booking>[]);
        if (!mounted) return;
        setState(() {
          _user = user;
          _bookings = bookings;
        });
      }
      final branches =
          await ApiService.getBranches().catchError((_) => <Branch>[]);
      if (!mounted) return;
      setState(() {
        _branches = branches;
        _loading = false;
      });
    } catch (_) {
      await ApiService.clearToken();
      if (!mounted) return;
      setState(() {
        _user = null;
        _loading = false;
      });
    }
  }

  Future<void> _submitAuth() async {
    setState(() => _loading = true);
    try {
      if (_isLoginMode) {
        await ApiService.login(
          email: _emailCtrl.text.trim(),
          password: _passCtrl.text,
        );
      } else {
        await ApiService.register(
          name: _nameCtrl.text.trim(),
          email: _emailCtrl.text.trim(),
          password: _passCtrl.text,
        );
      }
      await _initSession();
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: AppColors.error, content: Text(e.toString())),
      );
    }
  }

  Future<void> _lookupBooking() async {
    final ref = _refCtrl.text.trim();
    if (ref.isEmpty) return;
    try {
      final b = await ApiService.lookupBooking(ref);
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (_) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            backgroundColor: AppColors.navy900,
            title: Text('حجز رقم ${b.reference}',
                style: const TextStyle(color: AppColors.gold300)),
            content: Text(
              'الاسم: ${b.fullName}\nالحالة: ${b.status}\nالضيوف: ${b.guests}\nالإجمالي: ${b.totalSar.toStringAsFixed(0)} ر.س',
              style: const TextStyle(color: Colors.white, height: 1.7),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إغلاق'),
              ),
            ],
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: AppColors.error, content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: _loading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.gold500),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'حسابي وحجوزاتي',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                if (_user != null) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 26,
                            backgroundColor: AppColors.gold500,
                            child: Icon(Icons.person,
                                color: AppColors.navy950, size: 28),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _user!.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  _user!.email,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () async {
                              await ApiService.clearToken();
                              setState(() {
                                _user = null;
                                _bookings = [];
                              });
                            },
                            icon: const Icon(Icons.logout,
                                color: AppColors.error),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'حجوزاتي',
                    style: TextStyle(
                      color: AppColors.gold300,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (_bookings.isEmpty)
                    const Text(
                      'لا توجد حجوزات مسجلة حتى الآن.',
                      style: TextStyle(color: AppColors.textMuted),
                    )
                  else
                    ..._bookings.map(
                      (b) => Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(b.packageTitle ?? 'حجز ${b.reference}',
                              style: const TextStyle(color: Colors.white)),
                          subtitle: Text(
                            'المرجع: ${b.reference} • ${b.status}',
                            style: const TextStyle(
                                color: AppColors.textMuted, fontSize: 12),
                          ),
                          trailing: Text(
                            '${b.totalSar.toStringAsFixed(0)} ر.س',
                            style: const TextStyle(
                                color: AppColors.gold300,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                ] else ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            _isLoginMode ? 'تسجيل الدخول' : 'إنشاء حساب جديد',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (!_isLoginMode) ...[
                            TextField(
                              controller: _nameCtrl,
                              decoration:
                                  const InputDecoration(labelText: 'الاسم الكامل'),
                            ),
                            const SizedBox(height: 10),
                          ],
                          TextField(
                            controller: _emailCtrl,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                                labelText: 'البريد الإلكتروني'),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _passCtrl,
                            obscureText: true,
                            decoration:
                                const InputDecoration(labelText: 'كلمة المرور'),
                          ),
                          const SizedBox(height: 14),
                          ElevatedButton(
                            onPressed: _submitAuth,
                            child: Text(_isLoginMode ? 'دخول' : 'إنشاء الحساب'),
                          ),
                          TextButton(
                            onPressed: () =>
                                setState(() => _isLoginMode = !_isLoginMode),
                            child: Text(
                              _isLoginMode
                                  ? 'ليس لديك حساب؟ سجل الآن'
                                  : 'لديك حساب بالفعل؟ تسجيل الدخول',
                              style: const TextStyle(color: AppColors.gold300),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'الاستعلام عن حجز برقم المرجع',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _refCtrl,
                                decoration: const InputDecoration(
                                    hintText: 'مثال: SA-123456'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: _lookupBooking,
                              child: const Text('بحث'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                if (_branches.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  const Text(
                    'فروع SA للسياحة في المملكة (13 فرعاً)',
                    style: TextStyle(
                      color: AppColors.gold300,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ..._branches.map(
                    (br) => Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: const Icon(Icons.location_city,
                            color: AppColors.gold400),
                        title: Text(br.name,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 14)),
                        subtitle: Text(
                          '${br.city} — ${br.region}${br.phone != null ? ' • ${br.phone}' : ''}',
                          style: const TextStyle(
                              color: AppColors.textMuted, fontSize: 11),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}
