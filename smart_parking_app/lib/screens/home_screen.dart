import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  List<dynamic> _spots = [];
  Map<String, dynamic> _kpi = {'empty': 0, 'reserved': 0, 'occupied': 0};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() => _isLoading = true);
    try {
      final data = await _apiService.getSpots();
      if (mounted) {
        setState(() {
          _spots = data['data']['spots'];
          _kpi = data['data']['kpi'];
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(e.toString()),
          backgroundColor: AppTheme.badColor,
        ));
      }
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'empty':
        return AppTheme.okColor;
      case 'reserved':
        return AppTheme.warnColor;
      case 'occupied':
        return AppTheme.badColor;
      default:
        return Colors.grey;
    }
  }

  Widget _buildKPIBox(String title, int count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          border: Border.all(color: color.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(title, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(count.toString(), style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.w900)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bãi Đỗ Xe'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.pushNamed(context, '/history'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _apiService.clearToken();
              if (context.mounted) Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _fetchData,
        color: AppTheme.accent1,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  Row(
                    children: [
                      _buildKPIBox('Trống', _kpi['empty'], AppTheme.okColor),
                      const SizedBox(width: 10),
                      _buildKPIBox('Đã đặt', _kpi['reserved'], AppTheme.warnColor),
                      const SizedBox(width: 10),
                      _buildKPIBox('Có xe', _kpi['occupied'], AppTheme.badColor),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('VỊ TRÍ ĐỖ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                  const SizedBox(height: 12),
                  AnimationLimiter(
                    child: GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.2,
                      children: List.generate(
                        _spots.length,
                        (int index) {
                          final spot = _spots[index];
                          final statusColor = _getStatusColor(spot['status']);
                          return AnimationConfiguration.staggeredGrid(
                            position: index,
                            duration: const Duration(milliseconds: 375),
                            columnCount: 2,
                            child: ScaleAnimation(
                              child: FadeInAnimation(
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    side: BorderSide(color: statusColor.withOpacity(0.5), width: 2),
                                  ),
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        top: -10,
                                        right: -10,
                                        child: Icon(Icons.directions_car, size: 80, color: statusColor.withOpacity(0.1)),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(spot['spot'], style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                  decoration: BoxDecoration(color: statusColor.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                                                  child: Text(spot['status'].toUpperCase(), style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
                                                ),
                                                if (spot['plate'] != null && spot['plate'] != '') ...[
                                                  const SizedBox(height: 6),
                                                  Text(spot['plate'], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                                                ]
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.pushNamed(context, '/reserve');
          if (result == true) {
            _fetchData();
          }
        },
        backgroundColor: AppTheme.accent1,
        icon: const Icon(Icons.add, color: AppTheme.background),
        label: const Text('ĐẶT CHỖ', style: TextStyle(color: AppTheme.background, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
