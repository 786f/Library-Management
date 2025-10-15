import 'package:flutter/material.dart';
import 'package:library_management_system/Provider/book_provider.dart';
import 'package:library_management_system/Provider/user_selection_provider.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:library_management_system/Widgets/client_signup_dialog.dart';
import 'package:provider/provider.dart';

class AddToCartScreen extends StatelessWidget {
  const AddToCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    double totalPrice = bookProvider.calculateTotalPrice();

    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text("Cart")),
        backgroundColor: AppColor().client_btn_color,
        actions: [
          // Navigation button on the right side of the AppBar
          IconButton(
            icon: const Icon(Icons.assistant_navigation),
            onPressed: () {
              // Navigate to another screen (e.g., PaymentScreen)
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SignUpDialog(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Client Selection Dropdown
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Consumer<UserSelectionProvider>(
              builder: (context, userSelectionProvider, _) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Client',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width:
                          double.infinity, // Makes the dropdown take full width
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: userSelectionProvider.selectedUserName,
                        hint: const Text("Select a client"),
                        onChanged: (String? newValue) {
                          userSelectionProvider.updateUserSelection(newValue);
                        },
                        items: ["User One", "User Two", "User Three"]
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Selected Client: ${userSelectionProvider.selectedUserName ?? "None"}',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ],
                );
              },
            ),
          ),

          // Cart items display
          Expanded(
            child: ListView.builder(
              itemCount: bookProvider.cartItems.length,
              itemBuilder: (context, index) {
                final cartItem = bookProvider.cartItems[index];
                int quantity = cartItem['quantity'];
                double price =
                    double.tryParse(cartItem['price'].toString()) ?? 0.0;
                double itemTotal = price * quantity;

                return ListTile(
                  leading: cartItem['image'] != null
                      ? Image.file(cartItem['image'],
                          width: 50, height: 50, fit: BoxFit.cover)
                      : const Icon(Icons.book),
                  title: Text(cartItem['title']),
                  trailing: Text('Total: \Rs.${itemTotal.toString()}'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Author: ${cartItem['author']}'),
                      Text('Quantity: $quantity'),
                      Text('Price: \Rs.${price.toString()}'),
                    ],
                  ),
                );
              },
            ),
          ),

          // Total Price Display
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Total Price",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "\Rs.${totalPrice.toString()}",
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green),
                ),
              ],
            ),
          ),

          // Swipe to Pay Button
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
            child: GestureDetector(
              onTap: () {
                final userSelectionProvider =
                    Provider.of<UserSelectionProvider>(context, listen: false);

                // Check if a client is selected
                if (userSelectionProvider.selectedUserName == null) {
                  // Show a SnackBar if no client is selected
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please select a client!")),
                  );
                } else {
                  // Handle the payment process directly here
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Payment successful!")),
                  );
                  // Proceed with the payment logic, e.g., call an API or show confirmation
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                decoration: BoxDecoration(
                  color: AppColor().client_btn_color,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Center(
                  child: Text(
                    'Tap to Pay',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
