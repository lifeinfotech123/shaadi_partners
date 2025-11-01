import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/widgets/main_app_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../provider/vendor_registration_provider.dart';
import '../vendor_dashboard/bottom_navigation_bar.dart';


class AlbumScreen extends StatefulWidget {
  const AlbumScreen({super.key});

  @override
  State<AlbumScreen> createState() => _AlbumScreenState();
}

class _AlbumScreenState extends State<AlbumScreen> {
  @override
  void initState() {
    super.initState();
    final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
       // provider.getVendorGalleryImagesByVendorId(vendorId);
    _initializeData();
  }

  Future<void> _initializeData() async {
    final prefs = await SharedPreferences.getInstance();
    String? vendorId = prefs.getString('vendor_id');

    final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
    if (vendorId != null) {
      await provider.getVendorGalleryImagesByVendorId(vendorId);
    }
    print("vendorId::::::::::$vendorId");
  }

  Future<void> _pickImage(BuildContext context, VendorRegistrationProvider provider) async {
    await provider.fetchVendorDetails();

    if (provider.vendorID == null ||
        provider.vendorNAME == null ||
        provider.vendorEMAIL == null ||
        provider.vendorPHONENO == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vendor details are incomplete'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final picker = ImagePicker();
    final source = await showDialog<ImageSource>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Select Image Source', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo, color: Colors.green),
                title: const Text('Gallery'),
                onTap: () => Navigator.pop(context, ImageSource.gallery),
              ),
              // ListTile(
              //   leading: const Icon(Icons.camera, color: Colors.blue),
              //   title: const Text('Camera'),
              //   onTap: () => Navigator.pop(context, ImageSource.camera),
              // ),
            ],
          ),
        );
      },
    );

    if (source != null) {
      final image = await picker.pickImage(source: source);
      if (image != null) {
        final imageFile = File(image.path);
        final uploadSuccess = await provider.uploadGalleryImages(
          context: context,
          vendorName: provider.vendorNAME!,
          email: provider.vendorEMAIL!,
          phone: provider.vendorPHONENO!,
          imageFile: imageFile,
        );

        if (uploadSuccess) {
          final prefs = await SharedPreferences.getInstance();
          String? vendorId = prefs.getString('vendor_id');
          await provider.getVendorGalleryImagesByVendorId(vendorId!);

          // Show success dialog
          // _showSuccessDialog(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to upload image. Please try again.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }
  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Success', style: TextStyle(fontWeight: FontWeight.bold)),
          content: const Text('Image uploaded successfully!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => VendorBottomNavigationBar()),
                );
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text('Album Images', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Consumer<VendorRegistrationProvider>(
            builder: (context, provider, _) {
              return Column(
                children: [
                  Expanded(child: _buildGallerySection(provider)),
                  const SizedBox(height: 70), // Space for button
                ],
              );
            },
          ),
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: MainAppButton(
              text: 'Upload Image',
              onPressed: () {

                final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
                _pickImage(context, provider);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGallerySection(VendorRegistrationProvider provider) {
    final galleryData = provider.getVendorGalleryImagesByID?.data;

    if (galleryData == null || galleryData.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'No gallery image found',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      itemCount: galleryData.length,
      itemBuilder: (context, index) {
        final imageData = galleryData[index];
        return ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: imageData.pic == null || imageData.pic!.isEmpty
              ? Image.asset("assets/images/defaultimg.jpg", fit: BoxFit.cover)
              : Image.network(
            "https://shaadipartners.com/uplode/${imageData.pic}",
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.image_not_supported, size: 50, color: Colors.grey);
            },
          ),
        );
      },
    );
  }
}
