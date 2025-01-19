import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/vendor_registration_provider.dart';

class VendorExtraServices extends StatelessWidget {
  const VendorExtraServices({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Extra Services'),
      ),
      body: Consumer<VendorRegistrationProvider>(
        builder: (context, provider, child) {
          if (provider.getVendorExtraServicesByID == null) {
            // provider.getVendorVendorsExtraServicesByVendorId(); // Trigger API call
            return const Center(child: CircularProgressIndicator());
          }

          final servicesData = provider.getVendorExtraServicesByID?.data ?? [];

          if (servicesData.isEmpty) {
            return const Center(child: Text('No extra services available.'));
          }

          return ListView.builder(
            itemCount: servicesData.length,
            itemBuilder: (context, index) {
              final service = servicesData[index];
              return ListTile(
                title: Text(service.service ?? 'Unknown Service'),
              );
            },
          );
        },
      ),
    );
  }
}

