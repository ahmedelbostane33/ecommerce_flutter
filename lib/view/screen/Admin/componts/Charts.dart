import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Charts extends StatelessWidget {
  const Charts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Stack(
        children: [
          PieChart(
            PieChartData(
              sections: [
                PieChartSectionData(
                    value: 10,
                    color: Colors.red,
                    title: '10%',
                    radius: 10,
                    titleStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    )),
                PieChartSectionData(
                  value: 30,
                  color: Colors.green,
                  title: '30%',
                  radius: 30,
                  titleStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                PieChartSectionData(
                  value: 20,
                  color: Colors.blue,
                  title: '20%',
                  radius: 20,
                  titleStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                PieChartSectionData(
                  value: 25,
                  color: Colors.amber,
                  title: '25%',
                  radius: 25,
                  titleStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  ),
                ),
              ],
              centerSpaceRadius: 35,
              sectionsSpace: 2,
            ),
          ),
        ],
      ),
    );
  }
}
