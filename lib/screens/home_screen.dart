import 'package:expense_app/provider/expense_data.dart';
import 'package:expense_app/models/expense_item.dart';
import 'package:expense_app/widgets/expense_summary.dart';
import 'package:expense_app/widgets/expense_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    Provider.of<ExpenseData>(context, listen: false).prepareData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController newExpenseNameController =
        TextEditingController();
    final TextEditingController newExpenseAmountController =
        TextEditingController();
    final TextEditingController newExpenseCentsController =
        TextEditingController();

    final expenseProvider = Provider.of<ExpenseData>(context, listen: false);

    void save() {
      final newExpense = ExpenseItem(
        name: newExpenseNameController.text,
        amount:
            "${newExpenseAmountController.text}.${newExpenseCentsController.text}",
        dateTIme: DateTime.now(),
      );
      expenseProvider.addNewExpense(newExpense);
      Navigator.pop(context);
      newExpenseNameController.clear();
      newExpenseAmountController.clear();
      newExpenseCentsController.clear();
    }

    return Scaffold(
      backgroundColor: Colors.grey[200],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                contentPadding: EdgeInsets.all(12),
                title: Text("Add New Expense"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: newExpenseNameController,
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(hintText: "Expense Name"),
                    ),
                    Row(
                      spacing: 8,
                      children: [
                        Expanded(
                          child: TextField(
                            controller: newExpenseAmountController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(hintText: "Dollars"),
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: newExpenseCentsController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(hintText: "Cents"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Cancel"),
                  ),
                  TextButton(onPressed: () => save(), child: Text("Save")),
                ],
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Consumer<ExpenseData>(
            builder: (context, providerExpense, child) {
              return ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  SizedBox(height: 24),
                  ExpenseSummary(
                    startOfWeek: providerExpense.startOfWeekDate(),
                  ),
                  SizedBox(height: 24),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: providerExpense.getAllExpensesList().length,
                    itemBuilder: (context, index) {
                      return ExpenseTile(
                        name: providerExpense.overallExpensesList[index].name,
                        amount: providerExpense
                            .getAllExpensesList()[index]
                            .amount,
                        time: providerExpense
                            .getAllExpensesList()[index]
                            .dateTIme,
                        onDelete: (p1) {
                          providerExpense.deleteExpense(
                            providerExpense.getAllExpensesList()[index],
                          );
                        },
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
