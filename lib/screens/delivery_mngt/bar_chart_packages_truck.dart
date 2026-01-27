import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class BarChartPackagesTruck extends StatelessWidget {
  const BarChartPackagesTruck({super.key});

  @override
  Widget build(BuildContext context) {
    final repartidores = {
      'Repartidor 1': 60,
      'Repartidor 2': 25,
      'Repartidor 3': 40,
      'Repartidor 4': 15,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Bultos por repartidor', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 250,
              child: BarChart(
                BarChartData(
                  barGroups: repartidores.entries.map((e) {
                    final index = repartidores.keys.toList().indexOf(e.key);
                    return BarChartGroupData(x: index, barRods: [
                      BarChartRodData(toY: e.value.toDouble(), color: Colors.indigo, width: 16),
                    ]);
                  }).toList(),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, _) {
                          final name = repartidores.keys.elementAt(value.toInt());
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(name, style: const TextStyle(fontSize: 10)),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}