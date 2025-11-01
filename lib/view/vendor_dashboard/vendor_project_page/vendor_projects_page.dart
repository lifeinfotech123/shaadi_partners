
import 'dart:io';

import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shadi_flutter_master/view/vendor_extraservises_album_you_tube/album_screen.dart';
import 'package:shadi_flutter_master/view/vendor_extraservises_album_you_tube/extra_servises.dart';
import 'package:shadi_flutter_master/view/vendor_extraservises_album_you_tube/you_tube_screen.dart';
import '../../../provider/vendor_registration_provider.dart';

class VendorProjectsPage extends StatefulWidget {
  const VendorProjectsPage({super.key});

  @override
  State<VendorProjectsPage> createState() => _VendorProjectsPageState();
}

class _VendorProjectsPageState extends State<VendorProjectsPage> {

  bool _isUploading = false;
  final TextEditingController _youtubeUrlController = TextEditingController();
  XFile? selectedImage;
  Future<void> _pickImage(BuildContext context, VendorRegistrationProvider provider) async {
    await provider.fetchVendorDetails(); // Fetch vendor details first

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

    final ImagePicker picker = ImagePicker();
    try {
      final ImageSource? source = await showDialog<ImageSource>(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            title: const Text(
              'Select Image Source',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ListTile(
                //   leading: const Icon(Icons.camera_alt, color: Colors.blue),
                //   title: const Text('Camera'),
                //   onTap: () => Navigator.pop(context, ImageSource.camera),
                // ),
                ListTile(
                  leading: const Icon(Icons.photo, color: Colors.green),
                  title: const Text('Gallery'),
                  onTap: () => Navigator.pop(context, ImageSource.gallery),
                ),
              ],
            ),
          );
        },
      );

      if (source != null) {
        final XFile? image = await picker.pickImage(source: source);
        if (image != null) {
          setState(() {
            selectedImage = image;
          });

          try {
            final File imageFile = File(image.path);
            bool uploadSuccess = await provider.uploadGalleryImages(
              context: context,
              // context: context,
              // vendorId: provider.vendorID!,
              vendorName: provider.vendorNAME!,
              email: provider.vendorEMAIL!,
              phone: provider.vendorPHONENO!,
              imageFile: imageFile,
            );

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(uploadSuccess
                    ? 'Image uploaded successfully!'
                    : 'Failed to upload image. Please try again.'),
                backgroundColor: uploadSuccess ? Colors.green : Colors.red,
              ),
            );
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error uploading image: $e'),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to pick image'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }



  Future<void> _showYouTubeDialog() async {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text(
            'Enter YouTube URL',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: TextField(
            controller: _youtubeUrlController,
            decoration: const InputDecoration(
              labelText: 'YouTube URL',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final url = _youtubeUrlController.text.trim();
                if (url.isNotEmpty) {
                  // Process the YouTube URL (e.g., validation or submission)
                  print('YouTube URL: $url');
                  // provider.uploadYouTubeVedios(context, _youtubeUrlController.text);
                }
                Navigator.of(context).pop(); // Close dialog
              },
              child: const Text('Submitttt'),
            ),
          ],
        );
      },
    );
  }

  var provider = VendorRegistrationProvider();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.keyboard_backspace,color: Colors.white,)),
        title: const Text(
          'Our Projects',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.pink,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (selectedImage != null) ...[
                const Text(
                  'Selected Image',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    // child: Image.file(
                    //   File(selectedImage!.path),
                    //   width: double.infinity,
                    //   height: 200,
                    //   fit: BoxFit.cover,
                    // ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
              _buildProjectCard(
                onTap: (){
                  // _showExtraServicesDialog(context);
                  Get.to(ExtraServicesScreen());
                },
                context: context,
                icon: Icons.add_photo_alternate,
                title: "Extra Services",
                subtitle: "Add your service images",
                color: Colors.blue,
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.blueAccent],
                ),
              ),
              const SizedBox(height: 16),
              _buildProjectCard(
                context: context,
                icon: Icons.photo_library,
                title: "Album",
                // subtitle: "${selectedImage != null ? '1' : '0'} images",
                color: Colors.green,
                gradient: const LinearGradient(
                  colors: [Colors.green, Colors.greenAccent],
                ),
                // onTap: _isUploading
              //       ? null
              //       : () => _pickImage(context, provider),
              // ),
    onTap: (){
                  Get.to(AlbumScreen());
    }, subtitle: '',
              ),
              const SizedBox(height: 16),
              _buildProjectCard(
                context: context,
                icon: Icons.play_circle_filled,
                title: "YouTube Video",
                subtitle: "Share your videos",
                color: Colors.red,
                gradient: const LinearGradient(
                  colors: [Colors.red, Colors.redAccent],
                ),
                // onTap: _showYouTubeDialog,
                onTap: (){
                  Get.to(YouTubeScreen());
                }
              ),
            ],
          ),
        ),
      ),
    );
  }



  void _showExtraServicesDialog(BuildContext context) {
    final TextEditingController _controller = TextEditingController();
    final scaffoldMessenger = ScaffoldMessenger.of(context); // Capture ScaffoldMessenger

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add Extra Services'),
          content: TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: 'Enter extra services',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                String extraServices = _controller.text.trim();
                if (extraServices.isNotEmpty) {
                  // provider.updateExtraServices(context, extraServices); // Pass context here
                  Navigator.pop(context);
                } else {
                  scaffoldMessenger.showSnackBar(
                    SnackBar(
                      content: Text('Please enter extra services'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                }
              },
              child: Text('Submit'),
            ),
          ],
        );
      },
    );
  }




  Widget _buildProjectCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required Gradient gradient,
    VoidCallback? onTap,
  }) {
    return Card(
      color: Colors.white,
      elevation: 8,
      shadowColor: color.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: color,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

