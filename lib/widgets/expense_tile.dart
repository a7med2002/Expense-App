import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ExpenseTile extends StatelessWidget {
  final String name;
  final String amount;
  final DateTime time;
  final void Function(BuildContext) onDelete;

  const ExpenseTile({
    super.key,
    required this.name,
    required this.amount,
    required this.time,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(
        motion: StretchMotion(),
        children: [
          SlidableAction(
            onPressed: onDelete,
            icon: Icons.delete,
            backgroundColor: Colors.red,
          ),
        ],
      ),
      child: ListTile(
        title: Text(name),
        trailing: Text("\$$amount"),
        subtitle: Text("${time.day}/${time.month}/${time.year}"),
      ),
    );
  }
}
