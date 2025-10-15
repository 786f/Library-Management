import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:library_management_system/sidebar.dart';
import 'package:provider/provider.dart';

import '../Provider/transaction_provider.dart';

class Transition extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context, listen: false);

    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        backgroundColor: Header.backgroundColor,
        title: const Text(
          'Transaction',
          style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Form(
                key: provider.formKey,
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: provider.startDateController,
                        style: const TextStyle(fontSize: 18),
                        decoration: InputDecoration(
                          hintText: "Start date",
                          enabledBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF69808e)),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Header.backgroundColor),
                          ),
                        ),
                        readOnly: true,
                        onTap: () => provider.selectDate(context, provider.startDateController, isStartDate: true),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: provider.endDateController,
                        style: const TextStyle(fontSize: 18),
                        decoration: InputDecoration(
                          hintText: "End date",
                          enabledBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF69808e)),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Header.backgroundColor),
                          ),
                        ),
                        readOnly: true,
                        onTap: () => provider.selectDate(context, provider.endDateController, isStartDate: false),
                      ),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: () => provider.fetchTransactions(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Header.backgroundColor,
                        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                      ),
                      child: const Text("Search", style: TextStyle(fontSize: 17, color: Colors.white)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Consumer<TransactionProvider>(
                builder: (context, provider, child) {
                  if (provider.transactionLoading) {
                    return const Center(child: SpinKitFadingCircle(color: Colors.black));
                  }
                  return ListView.builder(
                    itemCount: provider.transactions.length,
                    itemBuilder: (context, index) {
                      final transaction = provider.transactions[index];
                      return Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 8),
                               Row(
                                 children: [
                                   Text(transaction['book_name'], style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                                   Spacer(),
                                   Text('QTY: ${transaction['qty']}', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                                 ],
                               ),
                              const SizedBox(height: 4),
                              const Text('Sell To', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 10)),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(transaction['client_name'] ?? 'Unknown',
                                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                                  const Spacer(),
                                  Text("${transaction['bookPrice']}",
                                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(transaction['sellDate'] ?? 'N/A',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black26)),
                                  const Spacer(),
                                  Text("By-${transaction['sellBy'] ?? 'Unknown'}",
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black26)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}