import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/ui/grocery/grocery_screen.dart';
import '../../models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key, required this.grocery});

  final Grocery grocery;

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itemName = "";
  int quantity = 0;

  late GroceryCategory selectedGroceryCategory;

  bool get showMessage => itemName.isNotEmpty;
  bool get isValueValid => itemName.length >= 5 && itemName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  bool get isQuantityValid => quantity > 5 && quantity < 10;  

  String get quantityMessage => 
    isQuantityValid ? "Valid" : "The quantity must be between 5 and 10.";

  void addQuantity(String newValue) {
    setState(() {
      quantity = int.parse(newValue) ?? 0;
    });
  }


  // TODO Task 2.2 : add the selected category state
  void onSelectCategory(GroceryCategory? newValue) {
    if (newValue == null) return
    setState(() {
      selectedGroceryCategory = newValue;
    });
  }

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => isValueValid && isQuantityValid && selectedGroceryCategory != null;

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    //  2 - Send it back to the GroceryScreen and close the form
    if (isFormValid == false) return;
    final newGrocery = Grocery(
      name: itemName, 
      quantity: quantity, 
      category: selectedGroceryCategory,
    );

    Navigator.pop(context);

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

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
          SizedBox(height: 8,),
          TextField(
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              label: Text("Quantity")
            ),
            onChanged: addQuantity,
          ),

          if(isValueValid)
            Text(quantityMessage,
              style: TextStyle(
                color: messageColor,
              ),
            ),

          // TODO Task 2.2 : add the category DropdownButton
          DropdownButton<GroceryCategory>(
            value: selectedGroceryCategory,
            isExpanded: true,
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
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null, 
                child: Text("Create")
              ),
              
            ],
          ),
        ],
      ),
    );
  }
}
