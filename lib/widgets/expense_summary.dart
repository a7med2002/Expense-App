import 'package:expense_app/widgets/Bar%20Graph/my_bar_graph.dart';
import 'package:expense_app/provider/dateTime/date_time_helper.dart';
import 'package:expense_app/provider/expense_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExpenseSummary extends StatelessWidget {
  final DateTime startOfWeek;
  const ExpenseSummary({super.key, required this.startOfWeek});

  @override
  Widget build(BuildContext context) {
    
    final sunday = convertDateTimeToString(
      startOfWeek.add(const Duration(days: 0)),
    );
    final monday = convertDateTimeToString(
      startOfWeek.add(const Duration(days: 1)),
    );
    final tuesday = convertDateTimeToString(
      startOfWeek.add(const Duration(days: 2)),
    );
    final wednesday = convertDateTimeToString(
      startOfWeek.add(const Duration(days: 3)),
    );
    final thursday = convertDateTimeToString(
      startOfWeek.add(const Duration(days: 4)),
    );
    final friday = convertDateTimeToString(
      startOfWeek.add(const Duration(days: 5)),
    );
    final saturday = convertDateTimeToString(
      startOfWeek.add(const Duration(days: 6)),
    );

    double calculateMax(
      ExpenseData value,
      String sunday,
      String monday,
      String tuesday,
      String wednesday,
      String thursday,
      String friday,
      String saturday,
    ) {
      double? max = 100;

      List<double> values = [
        value.calcilateDailyExpenseSummary()[sunday] ?? 0,
        value.calcilateDailyExpenseSummary()[monday] ?? 0,
        value.calcilateDailyExpenseSummary()[thursday] ?? 0,
        value.calcilateDailyExpenseSummary()[wednesday] ?? 0,
        value.calcilateDailyExpenseSummary()[tuesday] ?? 0,
        value.calcilateDailyExpenseSummary()[friday] ?? 0,
        value.calcilateDailyExpenseSummary()[saturday] ?? 0,
      ];
      values.sort();
      max = values.last * 1.1;
      return max == 0 ? 100 : max;
    }

    double calculateTotalWeek(
      ExpenseData value,
      String sunday,
      String monday,
      String tuesday,
      String wednesday,
      String thursday,
      String friday,
      String saturday,
    ) {
      List<double> values = [
        value.calcilateDailyExpenseSummary()[sunday] ?? 0,
        value.calcilateDailyExpenseSummary()[monday] ?? 0,
        value.calcilateDailyExpenseSummary()[thursday] ?? 0,
        value.calcilateDailyExpenseSummary()[wednesday] ?? 0,
        value.calcilateDailyExpenseSummary()[tuesday] ?? 0,
        value.calcilateDailyExpenseSummary()[friday] ?? 0,
        value.calcilateDailyExpenseSummary()[saturday] ?? 0,
      ];
      double total = 0;
      for (var i = 0; i < values.length; i++) {
        total += values[i];
      }

      return total;
    }

    return Consumer<ExpenseData>(
      builder: (_, expenseData, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Text(
              "Total Week: \$${calculateTotalWeek(expenseData, sunday, monday, tuesday, wednesday, thursday, friday, saturday)}",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 200,
              child: MyBarGraph(
                maxY: calculateMax(
                  expenseData,
                  sunday,
                  monday,
                  tuesday,
                  wednesday,
                  thursday,
                  friday,
                  saturday,
                ),
                sunAmount:
                    expenseData.calcilateDailyExpenseSummary()[sunday] ?? 0,
                thurAmount:
                    expenseData.calcilateDailyExpenseSummary()[thursday] ?? 0,
                tueAmount:
                    expenseData.calcilateDailyExpenseSummary()[tuesday] ?? 0,
                wedAmount:
                    expenseData.calcilateDailyExpenseSummary()[wednesday] ?? 0,
                friAmount:
                    expenseData.calcilateDailyExpenseSummary()[friday] ?? 0,
                monAmount:
                    expenseData.calcilateDailyExpenseSummary()[monday] ?? 0,
                satAmount:
                    expenseData.calcilateDailyExpenseSummary()[saturday] ?? 0,
              ),
            ),
          ],
        );
      },
    );
  }
}
