import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/services/seed_service.dart';
import 'package:movegui_admin_panel/viewmodels/order_evolution_label_view_model.dart';
import 'package:movegui_core/models/model.dart';
import 'package:uuid/uuid.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_cards.dart';

enum OrderEvolutionPeriod { oneDay, oneWeek, oneMonth, sixMonths, oneYear, max }

class OrderEvolutionPanel extends StatefulWidget {
  final List<OrderEvolutionLabelViewModel> labels;
  const OrderEvolutionPanel({super.key, required this.labels});

  @override
  State<OrderEvolutionPanel> createState() => _OrderEvolutionPanelState();
}

class _OrderEvolutionPanelState extends State<OrderEvolutionPanel> {
  static const Color _chartColor = Color(0xFF800020);
  late DashboardService service;
  late Map<String, int> orderdata;
  late OrderEvolutionPeriod _selectedPeriod;
  late OrderEvolutionLabelViewModel _selectedLabel;
  late SeedService seedService;
  List<FlSpot> _spots = [];
  bool _isLoading = false;
  int _requestId = 0;
  bool _initialized = false;
  List<String> _spotLabels = [];

  @override
  void initState() {
    super.initState();
    service = getIt<DashboardService>();
    seedService = getIt<SeedService>();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_initialized) return;
    _initialized = true;

    _selectedPeriod = OrderEvolutionPeriod.oneDay;

    _selectedLabel = widget.labels.firstWhere(
      (elem) => elem.period == _selectedPeriod && elem.enabled == true,
      orElse: () => OrderEvolutionLabelViewModel(
        title: AppLocalizations.of(context)!.oneDay,
        enabled: true,
        routeName: '',
        model: Model(
          id: Uuid().v4(),
          name: 'oneDay',
          createdAt: DateTime.now(),
        ),
        period: OrderEvolutionPeriod.oneDay,
      ),
    );

    _isLoading = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        getOrderData(_selectedLabel);
        _isLoading = false;
      }
    });
  }

  Future<void> getOrderData(OrderEvolutionLabelViewModel label) async {
    final requestId = ++_requestId;

    setState(() {
      _selectedLabel = label;
      _selectedPeriod = label.period;
      _isLoading = true;
    });

    try {
      final Map<String, int> data;

      if (!mounted || requestId != _requestId) return;
      data = await _getOrdersEvolutionData(label.period);

      final entries = data.entries.toList()
        ..sort((a, b) => a.key.compareTo(b.key));
      _spotLabels = entries.map((entry) => entry.key).toList();

      setState(() {
        orderdata = data;

        _spots = List.generate(
          entries.length,
          (index) => FlSpot(index.toDouble(), entries[index].value.toDouble()),
        );

        _isLoading = false;
      });
    } catch (error) {
      if (!mounted || requestId != _requestId) return;

      setState(() {
        _spots = [];
        _isLoading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erreur de chargement : $error')));
    }
  }

  Future<Map<String, int>> _getOrdersEvolutionData(
    OrderEvolutionPeriod period,
  ) async {
    if (service.api.env.enableDemoData) {
      return await seedService.getOrdersEvolution(period);
    } else {
      return await service.getOrdersEvolution(period);
    }
  }

  double get _minY {
    if (_spots.isEmpty) return 0;

    final minValue = _spots.map((spot) => spot.y).reduce(math.min);

    return math.max(0, minValue - _yPadding);
  }

  double get _maxY {
    if (_spots.isEmpty) return 10;

    final maxValue = _spots.map((spot) => spot.y).reduce(math.max);

    return maxValue + _yPadding;
  }

  double get _yPadding {
    if (_spots.isEmpty) return 10;

    final values = _spots.map((spot) => spot.y);

    final minValue = values.reduce(math.min);
    final maxValue = values.reduce(math.max);

    return math.max((maxValue - minValue) * 0.15, 1);
  }

  Widget _buildPeriodButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: widget.labels.map((label) {
        final selected = label == _selectedLabel;

        return OutlinedButton(
          onPressed: selected || _isLoading
              ? null
              : () {
                  setState(() {
                    _selectedLabel = label;
                  });

                  getOrderData(label);
                },
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,

            // Fond de la sélection
            backgroundColor: selected
                ? _chartColor.withValues(alpha: 0.08)
                : Colors.transparent,

            // Couleur du texte
            foregroundColor: selected ? _chartColor : Colors.grey.shade700,

            // Bordure
            side: BorderSide(
              color: selected ? _chartColor : Colors.transparent,
              width: 1,
            ),

            // Coins arrondis
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Text(
            label.title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildChart() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: _chartColor));
    }

    if (_spots.isEmpty) {
      return const Center(child: Text('Aucune commande disponible'));
    }

    final minX = _spots.first.x;
    final maxX = _spots.last.x;

    return LineChart(
      LineChartData(
        minX: minX == maxX ? minX - 1 : minX,
        maxX: minX == maxX ? maxX + 1 : maxX,
        minY: _minY,
        maxY: _maxY,

        gridData: FlGridData(
          show: true,

          drawHorizontalLine: true,
          drawVerticalLine: true,

          horizontalInterval: math.max((_maxY - _minY) / 4, 1),

          verticalInterval: math.max((_spots.length - 1) / 6, 1),

          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: Colors.grey.withValues(alpha: 0.12),
              strokeWidth: 0.7,
            );
          },

          getDrawingVerticalLine: (value) {
            return FlLine(
              color: Colors.grey.withValues(alpha: 0.08),
              strokeWidth: 0.7,
            );
          },
        ),

        borderData: FlBorderData(
          show: true,
          border: Border(
            left: BorderSide(color: Colors.grey.shade400, width: 1),
            bottom: BorderSide(color: Colors.grey.shade400, width: 1),
            top: BorderSide.none,
            right: BorderSide.none,
          ),
        ),

        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),

          bottomTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),

          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 42,
              interval: math.max((_maxY - _minY) / 3, 1),
              getTitlesWidget: (value, meta) {
                return SideTitleWidget(
                  meta: meta,
                  space: 10,
                  child: Text(
                    value.toInt().toString(),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                    ),
                  ),
                );
              },
            ),
          ),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),

        lineTouchData: LineTouchData(
          enabled: true,

          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => Colors.white,
            tooltipBorderRadius: BorderRadius.circular(8),

            getTooltipItems: (spots) {
              return spots.map((spot) {
                final index = spot.x.toInt();

                final date = index >= 0 && index < _spotLabels.length
                    ? _spotLabels[index]
                    : '';

                return LineTooltipItem(
                  '$date\n${spot.y.toInt()} commandes',

                  const TextStyle(
                    color: _chartColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                );
              }).toList();
            },
          ),

          getTouchedSpotIndicator: (barData, indexes) {
            return indexes.map((index) {
              return TouchedSpotIndicatorData(
                FlLine(
                  color: _chartColor.withValues(alpha: 0.25),
                  strokeWidth: 1,
                  dashArray: [4, 4],
                ),
                FlDotData(
                  show: true,
                  getDotPainter: (spot, percent, bar, index) {
                    return FlDotCirclePainter(
                      radius: 4,
                      color: Colors.white,
                      strokeWidth: 2,
                      strokeColor: _chartColor,
                    );
                  },
                ),
              );
            }).toList();
          },
        ),

        lineBarsData: [
          LineChartBarData(
            spots: _spots,
            isCurved: false,
            color: _chartColor,
            barWidth: 1.5,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  _chartColor.withValues(alpha: 0.18),
                  _chartColor.withValues(alpha: 0.07),
                  _chartColor.withValues(alpha: 0.0),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
        ],
      ),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DashBordCards(
      title: AppLocalizations.of(context)!.order_evolution_title,
      icon: Icons.trending_up,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 240, child: _buildChart()),
          const SizedBox(height: WidgetConstants.sepWidget),
          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 2, left: 40),
            child: _buildPeriodButtons(),
          ),

          // Boutons à la place de l'axe X
        ],
      ),
    );
  }
}
