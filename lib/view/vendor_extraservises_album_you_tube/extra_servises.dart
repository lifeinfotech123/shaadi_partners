import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/widgets/main_app_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../provider/vendor_registration_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/widgets/main_app_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../provider/vendor_registration_provider.dart';
import '../vendor_dashboard/bottom_navigation_bar.dart';


class ExtraServicesScreen extends StatefulWidget {
  const ExtraServicesScreen({super.key});

  @override
  State<ExtraServicesScreen> createState() => _ExtraServicesScreenState();
}

class _ExtraServicesScreenState extends State<ExtraServicesScreen> {
  Future<void> _initializeData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? newsavedvendorId = prefs.getString('vendor_id');

    if (newsavedvendorId == null || newsavedvendorId.isEmpty) {
      print('Error: vendor_id is null or empty!');
      return;
    }

    final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
    print('vendorId::::newsavedvendorId:::::::: $newsavedvendorId');

    await provider.getVendorVendorsExtraServicesByVendorId(newsavedvendorId);
    setState(() {});
  }

  @override
  void initState() {
    _initializeData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text('Extra Services', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(child: _buildExtraServicesSection(provider)),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: MainAppButton(
              text: 'Add Extra Services',
              onPressed: () => _showExtraServicesDialog(context, provider),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExtraServicesSection(VendorRegistrationProvider provider) {
    if (provider.getVendorExtraServicesByID == null) {
      return const Center(
        child: Text('No Extra Services Data Found', style: TextStyle(fontSize: 18, color: Colors.grey)),
      );
    }

    if (provider.getVendorExtraServicesByID!.data == null ||
        provider.getVendorExtraServicesByID!.data!.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    var extraServicesList = provider.getVendorExtraServicesByID!.data!;

    return Container(
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.shade100.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListView.builder(
        itemCount: extraServicesList.length,
        itemBuilder: (context, index) {
          var serviceData = extraServicesList[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.purple.shade100,
                  child: Icon(Icons.design_services, color: Colors.purple.shade700),
                ),
                title: Text(
                  serviceData.service ?? "No service available",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                trailing: IconButton(onPressed: (){
                  print(serviceData.id.toString());
                  provider.deleteExtraServices(context,serviceData.s0.toString());
                }, icon: Icon(Icons.close,color: Colors.red,),)
              ),
            ),
          );
        },
      ),
    );
  }

  void _showExtraServicesDialog(BuildContext context, VendorRegistrationProvider provider) {
    final TextEditingController _controller = TextEditingController();
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Add Extra Services'),
          content: TextField(
            controller: _controller,
            decoration: const InputDecoration(hintText: 'Enter extra services'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                String extraServices = _controller.text.trim();
                if (extraServices.isNotEmpty) {
                  provider.updateExtraServices(context, extraServices);
                  Navigator.pop(context);
                  _showSuccessDialog(context);
                } else {
                  scaffoldMessenger.showSnackBar(
                    const SnackBar(
                      content: Text('Please enter extra services'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                }
              },
              child: const Text('Submit'),
            ),
          ],
        );
      },
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Success', style: TextStyle(fontWeight: FontWeight.bold)),
          content: const Text('Extra service added successfully!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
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
}
