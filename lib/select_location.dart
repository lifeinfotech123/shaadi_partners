import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'package:shadi_flutter_master/view/dashboaard/dashboard.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart'as http;
import 'model/city_data.dart';

class LocationSelectScreen extends StatefulWidget {
  LocationSelectScreen({super.key});

  @override
  State<LocationSelectScreen> createState() => _LocationSelectScreenState();
}

class _LocationSelectScreenState extends State<LocationSelectScreen> {
  bool _isLoading = false;
  String? _errorMessage;
  List<String> _cities = [];

  @override
  void initState() {
    fetchCityData("1");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select City"),
      ),
      body: _buildCityOptions(),
    );
  }

  Widget _buildCityOptions() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(child: Text(_errorMessage!, style: const TextStyle(color: Colors.red)));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: _cities.map((city) {
          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => _confirmCitySelection(context, city),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                side: const BorderSide(color: Colors.grey),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text(
                city,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Future<void> _confirmCitySelection(BuildContext context, String cityName) async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirm City Selection"),
        content: Text("Do you want to select '$cityName'?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setString('selectedCity', cityName);
              Get.to(ShadiDashBoard());
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('selectedCity', cityName);
    }
  }

  Future<void> fetchCityData(String stateId) async {
    setState(() => _isLoading = true);
    try {
      final response = await http.get(
        Uri.parse("https://shaadipartners.com/api/get-city-api.php?state_id=$stateId"),
      );

      if (response.statusCode == 200) {
        String cleanResponse = response.body;
        if (cleanResponse.contains('}{')) {
          cleanResponse = cleanResponse.substring(0, cleanResponse.indexOf('}{') + 1);
        }

        final jsonData = json.decode(cleanResponse);
        if (jsonData['status'] == 'success' && jsonData['data'] != null) {
          final cityData = GetCityData.fromJson(jsonData);
          setState(() {
            _cities = (cityData.data ?? [])
                .map((city) => city.districtName ?? "")
                .toList()
              ..sort((a, b) => a.compareTo(b)); // Sort alphabetically
          });
        } else {
          setState(() => _errorMessage = 'No cities found');
        }
      } else {
        setState(() => _errorMessage = 'Failed to load cities: ${response.reasonPhrase}');
      }
    } catch (e) {
      setState(() => _errorMessage = 'Error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }
}
