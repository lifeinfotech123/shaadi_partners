import 'dart:convert';

import 'package:flutter/material.dart';

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path/path.dart';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';

class EditProfilePhoto extends StatefulWidget {
  const EditProfilePhoto({super.key});

  @override
  State<EditProfilePhoto> createState() => _EditProfilePhotoState();
}

class _EditProfilePhotoState extends State<EditProfilePhoto> {
  File? _image;
  final ImagePicker _picker = ImagePicker();
  String? _imageUrl;

  @override
  void initState() {
    super.initState();
    _loadProfileImage();
  }

  Future<void> _loadProfileImage() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _imageUrl = prefs.getString('profile_image_url');
    });
  }

  Future<void> _pickImage(BuildContext context) async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
      await _uploadImage(context);
    }
  }

  Future<void> _uploadImage(BuildContext context) async {
    if (_image == null) return;

    final prefs = await SharedPreferences.getInstance();
    String? vendorID = prefs.getString('vendor_id');

    if (vendorID == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vendor ID not found")),
      );
      return;
    }

    var request = http.MultipartRequest(
      'POST',
      Uri.parse('https://shaadipartners.com/api/update-profile-image.php'),
    );

    request.fields['vendor_id'] = vendorID;
    request.files.add(await http.MultipartFile.fromPath(
      'pic',
      _image!.path,
      filename: basename(_image!.path),
    ));

    try {
      var response = await request.send();
      var responseBody = await response.stream.bytesToString();
      var jsonResponse = jsonDecode(responseBody);

      print(responseBody); // Debugging: print response

      if (response.statusCode == 200 && jsonResponse['status'] == 'success') {
        if (jsonResponse.containsKey('image_url')) {
          String imageUrl = jsonResponse['image_url'];
          await prefs.setString('profile_image_url', imageUrl);

          setState(() {
            _imageUrl = imageUrl;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Profile Updated Successfully")),
          );

          Navigator.pop(context);
        } else {
          throw Exception("Image URL missing in API response");
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${jsonResponse['message']}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Upload Failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile Photo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage:
              _imageUrl != null && _imageUrl!.isNotEmpty ? NetworkImage(_imageUrl!) : null,
              child: _imageUrl == null || _imageUrl!.isEmpty
                  ? const Icon(Icons.person, size: 80)
                  : null,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                _pickImage(context);
              },
              child: const Text('Pick Image from Gallery'),
            ),
          ],
        ),
      ),
    );
  }
}
