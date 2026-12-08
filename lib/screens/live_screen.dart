import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class LiveScreen extends StatefulWidget {
  const LiveScreen({super.key});

  @override
  State<LiveScreen> createState() => _LiveScreenState();
}

class _LiveScreenState extends State<LiveScreen> {
  bool _loading = true;
  LiveApiResponse? _data;

  final _nameCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _cityCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final res = await ApiService.getLiveFull();
      if (!mounted) return;
      setState(() {
        _data = res;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  Future<void> _sendCongrats() async {
    if (_nameCtrl.text.trim().isEmpty || _msgCtrl.text.trim().isEmpty) return;
    setState(() => _sending = true);
    try {
      await ApiService.postCongratulation(
        senderName: _nameCtrl.text.trim(),
        branchOrCity:
            _cityCtrl.text.trim().isEmpty ? 'الرياض' : _cityCtrl.text.trim(),
        message: _msgCtrl.text.trim(),
      );
      _nameCtrl.clear();
      _cityCtrl.clear();
      _msgCtrl.clear();
      await _load();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: AppColors.success,
          content: Text('تم إرسال تهنئتك بنجاح!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: AppColors.error, content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = _data?.settings;
    final isLive = s?.isLive == true || s?.status == 'LIVE';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('حفل التدشين الرسمي والبث المباشر')),
        body: _loading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.gold500),
              )
            : RefreshIndicator(
                onRefresh: _load,
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF0F1E42), Color(0xFF060D1F)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: (isLive ? AppColors.error : AppColors.gold500)
                              .withValues(alpha: 0.6),
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            isLive ? Icons.podcasts : Icons.live_tv,
                            size: 46,
                            color: isLive ? AppColors.error : AppColors.gold400,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            s?.title.isNotEmpty == true
                                ? s!.title
                                : 'حفل التدشين الرسمي لمنصة SA للسياحة',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            s?.subtitle.isNotEmpty == true
                                ? s!.subtitle
                                : 'إطلاق شبكة فروع ومكاتب المملكة في 13 مدينة ومحافظة',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_data != null && _data!.agenda.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      const Text(
                        'برنامج وفقرات الحفل',
                        style: TextStyle(
                          color: AppColors.gold300,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ..._data!.agenda.map(
                        (item) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.gold500.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                item.time,
                                style: const TextStyle(
                                  color: AppColors.gold300,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(item.title,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold)),
                            subtitle: Text(item.description,
                                style: const TextStyle(
                                    color: AppColors.textMuted, fontSize: 11)),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    const Text(
                      'سجل التهاني والمباركات',
                      style: TextStyle(
                        color: AppColors.gold300,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextField(
                              controller: _nameCtrl,
                              decoration:
                                  const InputDecoration(labelText: 'الاسم'),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _cityCtrl,
                              decoration: const InputDecoration(
                                  labelText: 'المدينة أو الفرع'),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _msgCtrl,
                              maxLines: 2,
                              decoration: const InputDecoration(
                                  labelText: 'رسالة التهنئة'),
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: _sending ? null : _sendCongrats,
                              child: Text(_sending
                                  ? 'جاري الإرسال...'
                                  : 'إرسال التهنئة'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (_data != null)
                      ..._data!.congratulations.map(
                        (c) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            title: Text('${c.senderName} — ${c.branchOrCity}',
                                style: const TextStyle(
                                    color: AppColors.gold300,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold)),
                            subtitle: Text(c.message,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12)),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
      ),
    );
  }
}
