import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/vendor_registration_provider.dart';

class VendorContactUs extends StatelessWidget {
  const VendorContactUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Contact Us'),
      ),
      body: Consumer<VendorRegistrationProvider>(
        builder: (context, provider, child) {
          if (provider.getVendorContactUsByID == null) {
            // provider.getVendorContactUsByVendorId(); // Trigger API call
            return const Center(child: CircularProgressIndicator());
          }

          final contactData = provider.getVendorContactUsByID?.data ?? [];

          if (contactData.isEmpty) {
            return const Center(child: Text('No contact details available.'));
          }

          return ListView.builder(
            itemCount: contactData.length,
            itemBuilder: (context, index) {
              final contact = contactData[index];
              return ListTile(
                title: Text(contact.name ?? 'Unknown'),
                subtitle: Text(contact.email ?? 'No email provided'),
                trailing: Text(contact.number ?? 'No phone'),
              );
            },
          );
        },
      ),
    );
  }
}

