import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/vendor_registration_provider.dart';

class VendorReviewScreen extends StatelessWidget {
  const VendorReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reviewProvider = Provider.of<VendorRegistrationProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Reviews'),
      ),
      body: Consumer<VendorRegistrationProvider>(
        builder: (context, reviewProvider, child) {
          if (reviewProvider.isLoading) {  // Assuming you have an isLoading flag in your provider
            return const Center(child: CircularProgressIndicator());
          }

          if (reviewProvider.reviewByVendorID?.data == null ||
              reviewProvider.reviewByVendorID!.data!.isEmpty) {
            return const Center(child: Text('No reviews available'));
          }

          final reviews = reviewProvider.reviewByVendorID!.data!;

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: reviews.length,
            itemBuilder: (context, index) {
              final review = reviews[index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                child: ListTile(
                  title: Text(review.name ?? 'Anonymous'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Message: ${review.name ?? 'No message'}'),
                      Text('Rating: ${review.rating ?? 'N/A'}'),
                      Text('Date: ${review.date ?? 'N/A'}'),
                    ],
                  ),
                ),
              );
            },
          );
        },
      )
    );
  }
}
