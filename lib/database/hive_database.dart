import 'package:expense_app/models/expense_item.dart';
import 'package:hive/hive.dart';

class HiveDatabase {
  final _myBox = Hive.box("expense_database");

  void saveData(List<ExpenseItem> allExpenses) {
    final List<List<dynamic>> allExpensesFormatted = [];
    for (var expense in allExpenses) {
      List<dynamic> expenseFormated = [
        expense.name,
        expense.amount,
        expense.dateTIme,
      ];
      allExpensesFormatted.add(expenseFormated);
    }
    _myBox.put("ALL_EXPENSES", allExpensesFormatted);
  }

  List<ExpenseItem> readData() {
    List savedExpenses = _myBox.get("ALL_EXPENSES") ?? [];

    List<ExpenseItem> allExpenses = [];

    for (var i = 0; i < savedExpenses.length; i++) {
      final String name = savedExpenses[i][0];
      final String amount = savedExpenses[i][1];
      final DateTime date = savedExpenses[i][2];
      allExpenses.add(ExpenseItem(name: name, amount: amount, dateTIme: date));
    }

    return allExpenses;
  }
}
