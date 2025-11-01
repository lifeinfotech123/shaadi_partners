import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadi_flutter_master/widgets/main_app_button.dart';
import '../../model/city_data.dart';
import '../dashboaard/dashboard.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'customer_login.dart';

class CustomerSteps extends StatefulWidget {
  const CustomerSteps({super.key});

  @override
  State<CustomerSteps> createState() => _CustomerStepsState();
}

class _CustomerStepsState extends State<CustomerSteps> {
  int currentStep = 0;
  bool _isLoading = false;
  String? _errorMessage;
  List<String> _cities = [];

  final List<Map<String, dynamic>> steps = [
    {
      'title': 'Tell us who you are',
      'options': ['Bride', 'Groom', 'Other'],
    },
    {
      'title': 'Do you have a wedding date?',
      'isDatePicker': true,
    },
    {
      'title': 'Select City',
      'isCityPicker': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    fetchCityData("1"); // Replace "1" with your desired state_id
  }

  void _goToNextStep() {
    if (currentStep < steps.length - 1) {
      setState(() {
        currentStep++;
      });
    } else {
      _navigateToDashboard();
    }
  }

  void _navigateToDashboard() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => ShadiDashBoard()),
    );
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

  Future<void> _confirmCitySelection(String cityName) async {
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
              Get.off(ShadiDashBoard());
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('selectedCity', cityName);
      _goToNextStep();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MainAppButton(text: 'Customer Login',onPressed: (){
        Get.to(CustomerLogin());
      },),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  if (currentStep > 0) {
                    setState(() => currentStep--);
                  } else {
                    Navigator.pop(context);
                  }
                },
              ),
              const SizedBox(height: 20),
              Row(
                children: List.generate(
                  steps.length,
                      (index) => Expanded(
                    child: Container(
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: index <= currentStep
                            ? const Color(0xFFE91E63)
                            : Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Text(
                steps[currentStep]['title'],
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              if (steps[currentStep]['isDatePicker'] == true)
                _buildDatePicker()
              else if (steps[currentStep]['isCityPicker'] == true)
                SizedBox(
                    height: 400,
                    child: _buildCityOptions())
              else
                _buildOptions(steps[currentStep]['options']),
              const Spacer(),

              const Spacer(),

              Center(
                child: TextButton(
                  onPressed: _navigateToDashboard,
                  child: const Text(
                    'SKIP',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptions(List<String> options) {
    return Column(
      children: options.map((option) {
        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          width: double.infinity,
          child: OutlinedButton(
            onPressed: _goToNextStep,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              side: const BorderSide(color: Colors.grey),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text(
              option,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDatePicker() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(25),
      ),
      child: TextButton(
        onPressed: () async {
          final date = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime.now(),
            lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
          );

          if (date != null) {
            _goToNextStep();
          }
        },
        child: const Text(
          'Select Date',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),
      ),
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
      child: Column(
        children: _cities.map((city) {
          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => _confirmCitySelection(city),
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
}

