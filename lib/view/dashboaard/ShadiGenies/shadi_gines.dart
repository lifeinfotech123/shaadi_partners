import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/view/dashboaard/dashboard.dart';
import 'package:shadi_flutter_master/widgets/custom_textfield.dart';

import '../../../model/city_data.dart';
import '../../../model/state_data.dart';
import '../../../provider/vendor_registration_provider.dart';
import '../../../widgets/main_app_button.dart';

class ShadiGenies extends StatefulWidget {
  const ShadiGenies({super.key});

  @override
  _ShadiGeniesState createState() => _ShadiGeniesState();
}

class _ShadiGeniesState extends State<ShadiGenies> {
  final _formKey = GlobalKey<FormState>();
  bool _showAll = false;
  // Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _budgetController = TextEditingController();
  final _detailsController = TextEditingController();
  final _dateController = TextEditingController();

  bool _isFirstSection = true;

  void _nextSection() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isFirstSection = false;
      });
    }
  }

  InputDecoration _buildInputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    );
  }

  String? selectedCityId;
  String? selectedStateId;

  Future<void> _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      try {
        final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);

        // Prepare the data for submission
        final name = _nameController.text;
        final email = _emailController.text;
        final serviceDate = _dateController.text;
        final budget = _budgetController.text;
        final details = _detailsController.text;

        // Call the API
        await provider.geniesSubmit(
          context: context,
          name: name,
          email: email,
          address: selectedCityId.toString(),
          serviceDate: serviceDate,
          budget: budget,
          details: details,
          number: _phoneController.text,
          service: selectedCategories.toString(),
        );

        // Show success dialog
        if (mounted) { // Check if widget is still mounted
          await showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.purple.shade50,
                        Colors.pink.shade50,
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check_circle_outline,
                          color: Colors.green.shade700,
                          size: 48,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Success!',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Your form has been submitted successfully.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context); // Close the dialog
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ShadiDashBoard(),
                            ),
                                (route) => false, // This removes all previous routes
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'Continue',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }
      } catch (e) {
        // Show error message if submission fails
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error submitting form: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }
  List<String> selectedCategories = [];
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VendorRegistrationProvider>(context, listen: false)
          .fetchStateData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<VendorRegistrationProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Genie Monkey',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        elevation: 0,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section with gradient background
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.purple.shade100, Colors.purple.shade50],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Planning An Intimate Wedding',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Genie Monkey is have to help you.Please fill the form let us know details and requirement',
                        style: TextStyle(
                          color: Colors.purple,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Form Sections
                if (_isFirstSection) ...[
                  _buildAnimatedFormField(
                    child: TextFormField(
                      controller: _nameController,
                      decoration: _buildInputDecoration(
                        'Full Name',
                        Icons.person_outline,
                        // fillColor: Colors.grey.shade50,
                      ),
                      validator: (value) => value == null || value.isEmpty
                          ? 'Enter your name'
                          : null,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildAnimatedFormField(
                    child: TextFormField(
                      controller: _emailController,
                      decoration: _buildInputDecoration(
                        'Email',
                        Icons.email_outlined,
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your email';
                        }
                        final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                        if (!emailRegex.hasMatch(value)) {
                          return 'Enter a valid email address';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildAnimatedFormField(
                    child: TextFormField(
                      controller: _phoneController,
                      decoration: _buildInputDecoration(
                        'Phone Number',
                        Icons.phone_outlined,
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your phone number';
                        }
                        if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                          return 'Enter a valid 10-digit mobile number';
                        }
                        return null;
                      },
                    ),
                  ),

                  const SizedBox(height: 32),
                  MainAppButton(
                    onPressed: _nextSection,
                    text: 'Next',
                    // ),
                  ),
                ] else ...[
                  _buildAnimatedFormField(
                    child: GestureDetector(
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2101),
                        );
                        if (pickedDate != null) {
                          _dateController.text = "${pickedDate.toLocal()}".split(' ')[0];
                        }
                      },
                      child: AbsorbPointer(
                        child: CustomTextField(
                          label: 'Wedding Date',
                          controller: _dateController,
                          hintText: 'YYYY-MM-DD',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildAnimatedFormField(
                    child: DropdownButtonFormField<String>(
                      decoration: _buildInputDecoration(
                        'Select State',
                        Icons.location_on_outlined,
                        // fillColor: Colors.grey.shade50,
                      ),
                      value: selectedStateId,
                      hint: const Text('Please choose a state'),
                      isExpanded: true,
                      onChanged: (String? newValue) async {
                        setState(() {
                          selectedStateId = newValue;
                          selectedCityId = null;
                          provider.cities.clear();
                        });
                        if (newValue != null) {
                          await provider.fetchCityData(newValue);
                        }
                      },
                      items: provider.states
                          .map<DropdownMenuItem<String>>((StateData state) {
                        return DropdownMenuItem<String>(
                          value: state.sid,
                          child: Text(state.stateName ?? 'Unknown'),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Consumer<VendorRegistrationProvider>(
                    builder: (context, provider, child) {
                      if (provider.isLoading) {
                        return const Center(
                          child: CircularProgressIndicator(
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.purple),
                          ),
                        );
                      }
                      return _buildAnimatedFormField(
                        child: DropdownButtonFormField<String>(
                          decoration: _buildInputDecoration(
                            'Select City',
                            Icons.location_city_outlined,
                            // fillColor: Colors.grey.shade50,
                          ),
                          value: selectedCityId,
                          hint: const Text('Please choose a city'),
                          isExpanded: true,
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedCityId = newValue;
                            });
                          },
                          items: provider.cities
                              .map<DropdownMenuItem<String>>((CityData city) {
                            return DropdownMenuItem<String>(
                              value: city.districtName,
                              child: Text(city.districtName ?? 'Unknown'),
                            );
                          }).toList(),
                          validator: (value) => value == null || value.isEmpty
                              ? 'Please select a city'
                              : null,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  Consumer<VendorRegistrationProvider>(
                    builder: (context, provider, child) {
                      if (provider.categoryData == null) {
                        return const Center(
                          child: CircularProgressIndicator(
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.purple),
                          ),
                        );
                      }

                      final categories = provider.categoryData!.data ?? [];
                      final visibleCategories =
                          _showAll ? categories : categories.take(5).toList();

                      return _buildAnimatedFormField(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Select Categories',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ...visibleCategories.map((category) {
                              return CheckboxListTile(
                                title: Text(category.adminCatname ?? ''),
                                value: selectedCategories.contains(category.adminCatname),
                                onChanged: (bool? value) {
                                  setState(() {
                                    if (value == true) {
                                      selectedCategories.add(category.adminCatname!);
                                    } else {
                                      selectedCategories
                                          .remove(category.adminCid!);
                                    }
                                  });
                                },
                              );
                            }).toList(),
                            if (categories.length >
                                5) // Show button only if categories exceed 5
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    _showAll = !_showAll;
                                  });
                                },
                                child: Text(
                                  _showAll ? 'Show Less' : 'Show More',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  _buildAnimatedFormField(
                    child: DropdownButtonFormField<String>(
                      value: _budgetController.text.isNotEmpty ? _budgetController.text : null,
                      decoration: _buildInputDecoration(
                        'Budget',
                        Icons.money_outlined,
                      ),
                      items: [
                        '₹500000 to ₹1000000',
                        '₹1000001 to ₹1500000',
                        '₹1500001 to ₹2500000',
                        '₹2500001 to ₹5000000',
                        '₹5000001 to ₹7000000',
                        '₹5000000+',
                      ].map((range) {
                        return DropdownMenuItem<String>(
                          value: range,
                          child: Text(range),
                        );
                      }).toList(),
                      onChanged: (value) {
                        _budgetController.text = value ?? '';
                      },
                      validator: (value) =>
                      value == null || value.isEmpty ? 'Select your budget' : null,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildAnimatedFormField(
                    child: TextFormField(
                      controller: _detailsController,
                      decoration: _buildInputDecoration(
                        'Additional Details',
                        Icons.info_outline,
                        // fillColor: Colors.grey.shade50,
                      ),
                      maxLines: 3,
                      validator: (value) => value == null || value.isEmpty
                          ? 'Enter details'
                          : null,
                    ),
                  ),
                  const SizedBox(height: 32),
                  MainAppButton(
                    onPressed: _submitForm,
                    text: 'Submit',
                  ),
                  Container(
                    height: 200,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedFormField({required Widget child}) {
    return AnimatedOpacity(
      opacity: 1.0,
      duration: const Duration(milliseconds: 500),
      child: child,
    );
  }
}
