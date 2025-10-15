import 'package:flutter/material.dart';
import 'package:library_management_system/Api/Api.dart';

class TransactionProvider extends ChangeNotifier {
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  List<dynamic> transactions = [];
  bool isLoading = false;
  bool get transactionLoading => isLoading;

  Future<void> selectDate(BuildContext context, TextEditingController controller, {bool isStartDate = true}) async {
    DateTime now = DateTime.now();


    DateTime initialDate = isStartDate
        ? DateTime(now.year, now.month, 1)
        : DateTime(now.year, now.month + 1, 0);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      controller.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      notifyListeners();
    }
  }


  Future<void> fetchTransactions(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields correctly")),
      );
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      print(transactions);
      transactions = await Api.fetchTransactionHistory(

        context,
        startDate: startDateController.text,
        endDate: endDateController.text,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }

    isLoading = false;
    notifyListeners();
  }
}
