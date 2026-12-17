import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itemName = "";
  int quantity = 0;

  GroceryCategory? selectedGroceryCategory;

  bool get showMessage => itemName.isNotEmpty;
  bool get isValueValid => itemName.length >= 5 && itemName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  bool get isQuantityValid => quantity >= 5 && quantity <= 10;

  String get quantityMessage =>
      isQuantityValid ? "Valid" : "The quantity must be between 5 and 10.";

  void addQuantity(String newValue) {
    setState(() {
      quantity = int.tryParse(newValue) ?? 0;
    });
  }

  void onSelectCategory(GroceryCategory? newValue) {
    if (newValue == null) return;
    setState(() {
      selectedGroceryCategory = newValue;
    });
  }

  bool get isFormValid =>
      isValueValid && isQuantityValid && selectedGroceryCategory != null;

  void onCreate() {
    if (isFormValid == false) return;
    final category = selectedGroceryCategory;
    if (category == null) return;

    final newGrocery = Grocery(
      name: itemName,
      quantity: quantity,
      category: category,
    );

    Navigator.pop<Grocery>(context, newGrocery);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itemName = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),
          SizedBox(
            height: 8,
          ),
          TextField(
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(label: Text("Quantity")),
            onChanged: addQuantity,
          ),
          if (quantity > 0)
            Text(
              quantityMessage,
              style: TextStyle(
                color: isQuantityValid ? Colors.green : Colors.red,
              ),
            ),
          DropdownButton<GroceryCategory>(
            value: selectedGroceryCategory,
            isExpanded: true,
            hint: const Text("Category"),
            items: GroceryCategory.values.map((category) {
              return DropdownMenuItem<GroceryCategory>(
                value: category,
                child: Text(category.label),
              );
            }).toList(),
            onChanged: onSelectCategory,
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              ElevatedButton(
                  onPressed: isFormValid ? onCreate : null,
                  child: Text("Create")),
            ],
          ),
        ],
      ),
    );
  }
}
