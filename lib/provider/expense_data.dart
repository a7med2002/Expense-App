import 'package:expense_app/provider/dateTime/date_time_helper.dart';
import 'package:expense_app/database/hive_database.dart';
import 'package:expense_app/models/expense_item.dart';
import 'package:flutter/material.dart';

class ExpenseData extends ChangeNotifier {

  final db = HiveDatabase();

  List<ExpenseItem> overallExpensesList = [];

  List<ExpenseItem> getAllExpensesList() => overallExpensesList;

  void prepareData()  {
    if (db.readData().isNotEmpty) {
      overallExpensesList = db.readData();
    }
  }

  void addNewExpense(ExpenseItem newExpense) {
    overallExpensesList.add(newExpense);
    notifyListeners();
    db.saveData(overallExpensesList);
  }

  void deleteExpense(ExpenseItem expense) {
    overallExpensesList.remove(expense);
    notifyListeners();
    db.saveData(overallExpensesList);
  }

  String getDayTime(DateTime dateTime) {
    switch (dateTime.weekday) {
      case 1:
        return 'Mon';
      case 2:
        return 'Tue';
      case 3:
        return 'Wed';
      case 4:
        return 'Thur';
      case 5:
        return 'Fri';
      case 6:
        return 'Sat';
      case 7:
        return 'Sun';
      default:
        return '';
    }
  }

  DateTime startOfWeekDate() {
    DateTime? startOfWeek;

    DateTime today = DateTime.now();

    for (var i = 0; i < 7; i++) {
      if (getDayTime(today.subtract(Duration(days: i))) == 'Sun') {
        startOfWeek = today.subtract(Duration(days: i));
      }
    }
    return startOfWeek!;
  }


  Map<String, double> calcilateDailyExpenseSummary() {
    Map<String, double> dailyExpenseSummary = {
      // date(yyyymmdd) : amountTotalDay
    };

    for (var expense in overallExpensesList) {
      final date = convertDateTimeToString(expense.dateTIme);
      final amount = double.parse(expense.amount);
      if (dailyExpenseSummary.containsKey(date)) {
        double currentAmount = dailyExpenseSummary[date]!;
        currentAmount += amount;
        dailyExpenseSummary[date] = currentAmount;
      } else {
        dailyExpenseSummary.addAll({date: amount});
      }
    }
    return dailyExpenseSummary;
  }
}
