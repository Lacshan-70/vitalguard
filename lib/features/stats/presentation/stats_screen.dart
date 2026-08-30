import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:vitalguard/core/theme/app_colors.dart';
import 'package:vitalguard/core/widgets/stat_card.dart';
import 'package:google_fonts/google_fonts.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  int _selectedTabIndex = 1; // 0: Daily, 1: Weekly, 2: Monthly

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Health Trends',
          style: GoogleFonts.orbitron(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTabBar(),
            const SizedBox(height: 24),
            _buildChartCard(
              title: 'Heart Rate',
              currentValue: '72 bpm',
              lineColor: AppColors.danger,
              minY: 50,
              maxY: 120,
              spots: const [
                FlSpot(0, 70),
                FlSpot(1, 75),
                FlSpot(2, 68),
                FlSpot(3, 80),
                FlSpot(4, 72),
                FlSpot(5, 78),
                FlSpot(6, 72),
              ],
            ),
            const SizedBox(height: 24),
            _buildChartCard(
              title: 'Blood Oxygen (SpO2)',
              currentValue: '98 %',
              lineColor: AppColors.primary,
              minY: 90,
              maxY: 100,
              spots: const [
                FlSpot(0, 98),
                FlSpot(1, 97),
                FlSpot(2, 99),
                FlSpot(3, 98),
                FlSpot(4, 96),
                FlSpot(5, 98),
                FlSpot(6, 99),
              ],
            ),
            const SizedBox(height: 24),
            _buildChartCard(
              title: 'Body Temperature',
              currentValue: '36.8 °C',
              lineColor: AppColors.warning,
              minY: 35.5,
              maxY: 38.5,
              spots: const [
                FlSpot(0, 36.5),
                FlSpot(1, 36.6),
                FlSpot(2, 36.8),
                FlSpot(3, 37.1),
                FlSpot(4, 36.9),
                FlSpot(5, 36.7),
                FlSpot(6, 36.8),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Summary',
              style: GoogleFonts.dmSans(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: const [
                Expanded(
                  child: StatCard(
                    title: 'Average',
                    value: '74',
                    subtitle: 'bpm',
                    icon: Icons.monitor_heart,
                    color: AppColors.danger,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: StatCard(
                    title: 'Min',
                    value: '68',
                    subtitle: 'bpm',
                    icon: Icons.arrow_downward,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: StatCard(
                    title: 'Max',
                    value: '80',
                    subtitle: 'bpm',
                    icon: Icons.arrow_upward,
                    color: AppColors.warning,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Center(
      child: ToggleButtons(
        isSelected: [_selectedTabIndex == 0, _selectedTabIndex == 1, _selectedTabIndex == 2],
        onPressed: (index) {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        color: AppColors.textSecondary,
        selectedColor: AppColors.textPrimary,
        fillColor: AppColors.primary.withOpacity(0.2),
        borderColor: AppColors.cardBorder,
        selectedBorderColor: AppColors.primary,
        borderRadius: BorderRadius.circular(8),
        children: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text('Daily'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text('Weekly'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text('Monthly'),
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard({
    required String title,
    required String currentValue,
    required Color lineColor,
    required double minY,
    required double maxY,
    required List<FlSpot> spots,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.dmSans(
                  color: AppColors.textSecondary,
                  fontSize: 16,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: lineColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  currentValue,
                  style: GoogleFonts.orbitron(
                    color: lineColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: AppColors.divider,
                      strokeWidth: 1,
                      dashArray: [5, 5],
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 22,
                      getTitlesWidget: (value, meta) {
                        const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                        if (value.toInt() >= 0 && value.toInt() < days.length) {
                          return Text(
                            days[value.toInt()],
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: 6,
                minY: minY,
                maxY: maxY,
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: lineColor,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: AppColors.surface,
                          strokeWidth: 2,
                          strokeColor: lineColor,
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: lineColor.withOpacity(0.1),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((spot) {
                        return LineTooltipItem(
                          spot.y.toStringAsFixed(1),
                          const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
                        );
                      }).toList();
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
