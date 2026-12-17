import 'package:flutter/material.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/service/grocery_service.dart';
import 'package:grocery_project/ui/grocery/grocery_form.dart';
import 'package:grocery_project/ui/grocery/grocery_tile.dart';

class GroceryScreen extends StatefulWidget {
  const GroceryScreen({super.key, required this.groceryService});

  final GroceryService groceryService;

  @override
  State<GroceryScreen> createState() {
    return _GroceryScreenState();
  }
}

class _GroceryScreenState extends State<GroceryScreen> {
  void onCreateGrocery() async {
    final newGrocery = await showModalBottomSheet<Grocery>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return const GroceryForm();
      },
    );

    if (newGrocery == null) return;

    widget.groceryService.addGrocery(newGrocery);
    setState(() {});
  }

  void onRemoveGrocery(Grocery grocery) {
    widget.groceryService.removeGrocery(grocery.id);
    setState(() {});
  }

  Widget get content {
    Widget content = Center(child: Text('No items added yet.'));

    List<Grocery> allGrocery = widget.groceryService.groceries;
    if (allGrocery.isNotEmpty) {
      content = ListView.builder(
        itemCount: widget.groceryService.groceries.length,
        itemBuilder: (context, index) {
          Grocery grocery = widget.groceryService.groceries[index];

          return Dismissible(
            key: ValueKey(grocery.id),
            direction: DismissDirection.endToStart,
            onDismissed: (_) => onRemoveGrocery(grocery),
            background: Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(right: 20),
              color: Colors.red,
              child: Icon(Icons.delete, color: Colors.white),
            ),
            child: GroceryTile(grocery: grocery),
          );
        },
      );
    }
    return content;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: onCreateGrocery, icon: Icon(Icons.add)),
        ],
        title: const Text('Your Groceries'),
      ),
      body: content,
    );
  }
}
