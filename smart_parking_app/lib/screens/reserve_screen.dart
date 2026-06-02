import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class ReserveScreen extends StatefulWidget {
  const ReserveScreen({super.key});

  @override
  State<ReserveScreen> createState() => _ReserveScreenState();
}

class _ReserveScreenState extends State<ReserveScreen> {
  final ApiService _apiService = ApiService();
  final _formKey = GlobalKey<FormState>();
  
  final _tenController = TextEditingController();
  final _sdtController = TextEditingController();
  final _bienSoController = TextEditingController();
  String? _selectedSpot;
  final _gioController = TextEditingController(text: '1');
  final _tienController = TextEditingController(text: '0');
  
  bool _isLoading = false;
  List<String> _emptySpots = [];

  @override
  void initState() {
    super.initState();
    _fetchEmptySpots();
  }

  Future<void> _fetchEmptySpots() async {
    try {
      final data = await _apiService.getSpots();
      if (mounted) {
        setState(() {
          final spots = data['data']['spots'] as List;
          _emptySpots = spots.where((s) => s['status'] == 'empty').map((s) => s['spot'] as String).toList();
          if (_emptySpots.isNotEmpty) _selectedSpot = _emptySpots.first;
        });
      }
    } catch (e) {
      // ignore
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedSpot == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Không có ô trống nào để đặt!')));
      return;
    }

    setState(() => _isLoading = true);
    try {
      final payload = {
        'ten': _tenController.text,
        'sdt': _sdtController.text,
        'bien_so': _bienSoController.text,
        'spot': _selectedSpot,
        'gio_du_kien': int.tryParse(_gioController.text) ?? 1,
        'so_tien_nap': int.tryParse(_tienController.text) ?? 0,
      };
      
      final res = await _apiService.reserveSpot(payload);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message']), backgroundColor: AppTheme.okColor));
        Navigator.pop(context, true); // return true to refresh
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()), backgroundColor: AppTheme.badColor));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đặt Chỗ Mới')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _tenController,
                        decoration: const InputDecoration(labelText: 'Họ tên'),
                        validator: (v) => v!.isEmpty ? 'Vui lòng nhập tên' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _sdtController,
                        decoration: const InputDecoration(labelText: 'Số điện thoại'),
                        keyboardType: TextInputType.phone,
                        validator: (v) => v!.isEmpty ? 'Vui lòng nhập SĐT' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _bienSoController,
                        decoration: const InputDecoration(labelText: 'Biển số xe (VD: 80T-8888)'),
                        textCapitalization: TextCapitalization.characters,
                        validator: (v) => v!.isEmpty ? 'Vui lòng nhập biển số' : null,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Chọn ô đỗ', style: TextStyle(color: AppTheme.textMuted)),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _selectedSpot,
                        decoration: const InputDecoration(filled: true, fillColor: AppTheme.cardColorLight),
                        items: _emptySpots.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                        onChanged: (v) => setState(() => _selectedSpot = v),
                        hint: const Text('Đang tải...'),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _gioController,
                        decoration: const InputDecoration(labelText: 'Thời gian đỗ dự kiến (Giờ)'),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _tienController,
                        decoration: const InputDecoration(labelText: 'Số tiền nạp trước (VNĐ)'),
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('XÁC NHẬN ĐẶT CHỖ'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
