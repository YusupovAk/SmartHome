
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PowerConsumedChart extends StatelessWidget {
  const PowerConsumedChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Power Consumed', style: Theme.of(context).textTheme.titleMedium),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Text('Month', style: Theme.of(context).textTheme.bodyMedium),
                  const Icon(Icons.keyboard_arrow_down, size: 16),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 30),
        SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: const [
                    FlSpot(0, 1.5),
                    FlSpot(1, 1.8),
                    FlSpot(2, 1.2),
                    FlSpot(3, 2.5),
                    FlSpot(4, 2.0),
                    FlSpot(5, 3.2),
                    FlSpot(6, 2.8),
                    FlSpot(7, 3.5),
                    FlSpot(8, 3.0),
                  ],
                  isCurved: true,
                  color: Theme.of(context).colorScheme.primary,
                  barWidth: 3,
                  isStrokeCapRound: true,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(show: false),
                ),
                LineChartBarData(
                  spots: const [
                    FlSpot(0, 0.5),
                    FlSpot(1, 1.0),
                    FlSpot(2, 0.8),
                    FlSpot(3, 1.5),
                    FlSpot(4, 1.2),
                    FlSpot(5, 2.0),
                    FlSpot(6, 1.8),
                    FlSpot(7, 2.5),
                    FlSpot(8, 2.2),
                  ],
                  isCurved: true,
                  color: Colors.purpleAccent,
                  barWidth: 3,
                  isStrokeCapRound: true,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(show: false),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
