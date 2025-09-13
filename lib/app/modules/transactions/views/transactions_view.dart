import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/transactions_controller.dart';

class TransactionsView extends GetView<TransactionsController> {
  const TransactionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.transactions.isEmpty) {
          return const Center(
            child: Text('No transactions yet.'),
          );
        }

        return ListView.builder(
          itemCount: controller.transactions.length,
          itemBuilder: (context, index) {
            final transaction = controller.transactions[index];
            return Card(
              margin: const EdgeInsets.all(8.0),
              child: ExpansionTile(
                title: Text('Transaction #${transaction.id}'),
                subtitle: Text(
                  '${DateFormat.yMd().add_jms().format(transaction.date)} - Total: \$${transaction.total.toStringAsFixed(2)}',
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Items:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        ...transaction.items.map((item) => ListTile(
                              title: Text(item['name'] as String),
                              trailing: Text('\$${(item['price'] as double).toStringAsFixed(2)}'),
                            )),
                        const Divider(),
                        Text('Subtotal: \$${transaction.subtotal.toStringAsFixed(2)}'),
                        Text('Discount: -\$${transaction.discount.toStringAsFixed(2)}'),
                        Text('Total: \$${transaction.total.toStringAsFixed(2)}'),
                        Text('Payment Method: ${transaction.paymentMethod}'),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
