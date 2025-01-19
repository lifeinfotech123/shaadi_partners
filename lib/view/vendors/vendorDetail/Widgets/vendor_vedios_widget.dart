
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/vendor_registration_provider.dart';

class VendorVedios extends StatelessWidget {
  const VendorVedios({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Videos'),
      ),
      body: Consumer<VendorRegistrationProvider>(
        builder: (context, provider, child) {
          if (provider.getVendorVideoByID == null) {
            // provider.getVendorVideosByVendorId(); // Trigger API call
            return const Center(child: CircularProgressIndicator());
          }

          final videosData = provider.getVendorVideoByID?.data ?? [];

          if (videosData.isEmpty) {
            return const Center(child: Text('No videos available.'));
          }

          return ListView.builder(
            itemCount: videosData.length,
            itemBuilder: (context, index) {
              final video = videosData[index];
              return ListTile(
                title: Text('Video ${index + 1}'),
                subtitle: Text(video.videoLink ?? 'No link available'),
                onTap: () {
                  // Handle video playback logic
                  print('Play video: ${video.videoLink}');
                },
              );
            },
          );
        },
      ),
    );
  }
}

