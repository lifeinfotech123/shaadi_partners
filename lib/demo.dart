import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/provider/vendor_registration_provider.dart';

class Demo extends StatelessWidget {
  const Demo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: Consumer<VendorRegistrationProvider>(
  builder: (context, provider, child) {
    if (provider.isLoading) {
      return Center(child: CircularProgressIndicator());
    } else if (provider.errorMessage!.isNotEmpty) {
      return Center(child: Text('Error: ${provider.errorMessage}'));
    } else {
      return _buildSpecializationsSection(provider);
    }
  },
),
    );
  }
  Widget _buildSpecializationsSection(VendorRegistrationProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your Specializations',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF34495E),
            ),
          ),
          const SizedBox(height: 16),
          ...provider.checkboxValues.keys.map((title) {
            return CheckboxListTile(
              title: Text(title),
              value: provider.checkboxValues[title],
              onChanged: (bool? value) {
                if (value != null) {
                  provider.updateCheckboxValue(title, value);
                }
              },
              activeColor: const Color(0xFF9B59B6),
              contentPadding: EdgeInsets.zero,
            );
          }).toList(),
        ],
      ),
    );
  }
}
