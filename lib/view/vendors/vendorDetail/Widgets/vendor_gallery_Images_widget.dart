import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/vendor_registration_provider.dart';

class VendorGalleryImages extends StatelessWidget {
  const VendorGalleryImages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Gallery Images'),
      ),
      body: Consumer<VendorRegistrationProvider>(
        builder: (context, provider, child) {
          if (provider.getVendorGalleryImagesByID == null) {
            // provider.getVendorGalleryImagesByVendorId(); // Trigger API call
            return const Center(child: CircularProgressIndicator());
          }

          final galleryData = provider.getVendorGalleryImagesByID?.data ?? [];

          if (galleryData.isEmpty) {
            return const Center(child: Text('No gallery images available.'));
          }

          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: galleryData.length,
            itemBuilder: (context, index) {
              final image = galleryData[index];
              return Image.network("https://shaadipartners.com/admin/uplode/"+image.pic.toString() ?? '', fit: BoxFit.cover);
            },
          );
        },
      ),
    );
  }
}


