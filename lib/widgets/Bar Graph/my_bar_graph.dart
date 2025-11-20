import 'package:expense_app/models/bar_data.dart';
import 'package:expense_app/provider/expense_data.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MyBarGraph extends StatelessWidget {
  final double maxY;
  final double sunAmount;
  final double monAmount;
  final double tueAmount;
  final double wedAmount;
  final double thurAmount;
  final double friAmount;
  final double satAmount;
  const MyBarGraph({
    super.key,
    required this.maxY,
    required this.friAmount,
    required this.monAmount,
    required this.satAmount,
    required this.sunAmount,
    required this.thurAmount,
    required this.tueAmount,
    required this.wedAmount,
  });

  @override
  Widget build(BuildContext context) {
    BarData myBarData = BarData(
      friAmount: friAmount,
      monAmount: monAmount,
      satAmount: satAmount,
      sunAmount: sunAmount,
      thurAmount: thurAmount,
      tueAmount: tueAmount,
      wedAmount: wedAmount,
    );

    myBarData.initializedBarData();
    return BarChart(
      BarChartData(
        maxY: maxY,
        minY: 0,
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          show: true,
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: getBottomTitle,
            ),
          ),
        ),
        barGroups: myBarData.barData
            .map(
              (data) => BarChartGroupData(
                x: data.x,
                barRods: [
                  BarChartRodData(
                    toY: data.y,
                    color: Colors.black,
                    width: 25,
                    borderRadius: BorderRadius.circular(4),
                    backDrawRodData: BackgroundBarChartRodData(
                      show: true,
                      fromY: 0,
                      toY: maxY,
                      color: Colors.grey[300],
                    ),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}

Widget getBottomTitle(double value, TitleMeta meta) {
  const style = TextStyle(
    color: Colors.grey,
    fontWeight: FontWeight.bold,
    fontSize: 14,
  );
  Widget text;
  switch (value.toInt()) {
    case 0:
      text = const Text("S", style: style);
      break;
    case 1:
      text = const Text("M", style: style);
      break;
    case 2:
      text = const Text("T", style: style);
      break;
    case 3:
      text = const Text("W", style: style);
      break;
    case 4:
      text = const Text("T", style: style);
      break;
    case 5:
      text = const Text("F", style: style);
      break;
    case 6:
      text = const Text("S", style: style);
      break;
    default:
      text = const Text("", style: style);
      break;
  }
  return SideTitleWidget(meta: meta, child: text);
}
