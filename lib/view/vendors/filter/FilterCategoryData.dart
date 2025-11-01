import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../../../provider/vendor_registration_provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FilterCategoryData extends StatefulWidget {
  const FilterCategoryData({super.key});

  @override
  State<FilterCategoryData> createState() => _FilterCategoryDataState();
}

class _FilterCategoryDataState extends State<FilterCategoryData> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VendorRegistrationProvider>(context, listen: false).showCategoryData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Categories',style: TextStyle(color: Colors.white),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Category Dropdown
            Consumer<VendorRegistrationProvider>(
              builder: (context, provider, child) {
                if (provider.categoryData == null) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Select Category',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  value: provider.selectedCategory,
                  items: provider.categoryData!.data
                      ?.map((category) => DropdownMenuItem(
                    value: category.adminCid,
                    child: Text(category.adminCatname ?? ''),
                  ))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      provider.selectedCategory = value;
                      provider.getAllVendorsCategoryByID(value);
                    }
                  },
                );
              },
            ),
            const SizedBox(height: 20),

            // Vendor List
            Expanded(
              child: Consumer<VendorRegistrationProvider>(
                builder: (context, provider, child) {
                  // Check if loading
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // Check if data is null
                  if (provider.filterDataCategoryId?.data == null) {
                    return const Center(child: Text('No vendors found'));
                  }

                  // Display vendor list
                  return ListView.builder(
                    itemCount: provider.filterDataCategoryId?.data?.length ?? 0,
                    itemBuilder: (context, index) {
                      final vendor = provider.filterDataCategoryId!.data![index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          title: Text(vendor.name ?? 'Unknown Vendor'),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('City: ${vendor.districtName ?? 'N/A'}'),
                              Text('Contact: ${vendor.number ?? 'N/A'}'),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}