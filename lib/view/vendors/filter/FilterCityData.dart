import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/city_data.dart';
import '../../../provider/vendor_registration_provider.dart';
class FilterCityData extends StatefulWidget {
  const FilterCityData({super.key});

  @override
  State<FilterCityData> createState() => _FilterCityDataState();
}

class _FilterCityDataState extends State<FilterCityData> {
  String? district_name;

  @override
  void initState() {
    Provider.of<VendorRegistrationProvider>(context, listen: false)
        .fetchCityData("1");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select City and Vendors',style: TextStyle(color: Colors.white),),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Consumer<VendorRegistrationProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  if (provider.errorMessage != null) {
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        provider.errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  return DropdownButtonFormField<String>(
                    value: district_name,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      hintText: 'Select a city',
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    items: provider.cities
                        .map<DropdownMenuItem<String>>((dynamic city) {
                      final CityData cityData = city as CityData;
                      return DropdownMenuItem<String>(
                        value: cityData.did,
                        child: Text(
                          cityData.districtName ?? 'Unknown',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        district_name = newValue;
                      });
                      // provider.getAllVendorsData(newValue!);
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select a city';
                      }
                      return null;
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            // Vendors List Section
            Expanded(
              child: Consumer<VendorRegistrationProvider>(
                builder: (context, provider, child) {
                  // Show loading state
                  if (provider.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  // Show error message (e.g., 404 or other errors)
                  if (provider.errorMessage != null) {
                    return Center(
                      child: Text(
                        provider.errorMessage!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  // Check if vendors are loaded
                  if (provider.vendorResponse == null) {
                    return const Center(
                      child: Text(
                        'Select a city to view vendors',
                        style: TextStyle(fontSize: 16),
                      ),
                    );
                  }

                  // Check if there are vendors in the response
                  if (provider.vendorResponse!.data!.isEmpty) {
                    return const Center(
                      child: Text(
                        'No vendors are there in this city.',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    );
                  }

                  // Display list of vendors
                  return ListView.builder(
                    itemCount: provider.vendorResponse!.data!.length,
                    itemBuilder: (context, index) {
                      final vendor = provider.vendorResponse!.data![index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          title: Text(vendor.name.toString()),
                          subtitle: Text('Category: ${vendor.email}'),
                          trailing: Text('Price: ${vendor.price}'),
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













