import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/payment_provider.dart';

class PaymentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final paymentProvider = Provider.of<PaymentProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Payment')),
      body: Center(
        child: paymentProvider.isLoading
            ? CircularProgressIndicator()
            : ElevatedButton(
          onPressed: () async {
            await paymentProvider.fetchPaymentDetails();
            // paymentProvider.openCheckout();
          },
          child: Text('Make Payment'),
        ),
      ),
    );
  }
}
