
import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:progress_stepper/progress_stepper.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/view/VendorRegistrationForm/showPlanDataStepFour.dart';
import '../../model/city_data.dart';
import '../../model/filterdata_by_categoryID.dart';
import '../../model/state_data.dart';
import '../../provider/vendor_registration_provider.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/main_app_button.dart';
import '../dashboaard/dashboard.dart';

class VendorRegistrationForm extends StatefulWidget {
  const VendorRegistrationForm({Key? key}) : super(key: key);
  @override
  State<VendorRegistrationForm> createState() => _VendorRegistrationFormState();
}

class _VendorRegistrationFormState extends State<VendorRegistrationForm> {
  final _formKey = GlobalKey<FormState>();

  String? selectedCategory;
  String? selectedState;
  String? selectedDistrict;
  String? selectedCity;

  // Form Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final passwordController = TextEditingController();
  String? selectedStateId;
  String? selectedCityId;
  final TextEditingController instagramController = TextEditingController();
  final TextEditingController facebookController = TextEditingController();
  final TextEditingController twitterController = TextEditingController();
  final TextEditingController youtubeController = TextEditingController();
  final TextEditingController aboutYouController = TextEditingController();
  @override
  void initState() {
    super.initState();
    // Defer execution until after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VendorRegistrationProvider>(context, listen: false).fetchStateData();
      Provider.of<VendorRegistrationProvider>(context, listen: false)
          .fetchVendorPlanStepFour();
    });
    final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
    provider.showCategoryData();
  }
  final TextEditingController _vendorIdController = TextEditingController();
  final TextEditingController _panController = TextEditingController();
  final TextEditingController _aadhaarController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  @override
  void dispose() {
    _vendorIdController.dispose();
    _panController.dispose();
    _aadhaarController.dispose();
    _priceController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VendorRegistrationProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text('Vendor Registration'),
        leading: IconButton(
            onPressed: () {
              Get.to(ShadiDashBoard());
            },
            icon: Icon(Icons.add)
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Add the progress stepper
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: ProgressStepper(
                currentStep: provider.currentStep,
                stepCount: 4,
                width: MediaQuery.of(context).size.width - 70,
                height: 20,
                padding: 20,
                progressColor: Colors.pink.shade200,
              ),
            ),

            // Step content
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _buildStepContent(provider.currentStep),
            ),

            // Navigation buttons
            const SizedBox(height: 20),

          ],
        ),
      ),
    );;
  }





  Widget _buildTextField(String label, TextEditingController controller, {bool isPassword = false, IconData? prefixIcon}) {
    return CustomTextField(
      controller: controller, label: label,
    );
  }


  //-------------------------------Step 1------------------------
  Widget stepOne(){
    final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 40),

          const SizedBox(height: 20),
          // District Dropdown
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Select State',
            ),
            value: selectedStateId,
            hint: const Text('Please choose a state'),
            isExpanded: true,
            onChanged: (String? newValue) async {
              setState(() {
                selectedStateId = newValue;
                selectedCityId = null; // Reset city selection
                provider.cities.clear(); // Clear city list before fetching new ones
              });
              if (newValue != null) {
                await provider.fetchCityData(newValue);
                // Do not call setState here, UI will update via provider.notifyListeners()
              }
              print("Selected State ID: $newValue");
            },


            items: provider.states.map<DropdownMenuItem<String>>((StateData state) {
              return DropdownMenuItem<String>(
                value: state.sid,
                child: Text(state.stateName ?? 'Unknown'),
              );
            }).toList(),
          ),

          const SizedBox(height: 16),

          // City Dropdown
          Consumer<VendorRegistrationProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (provider.errorMessage != null) {
                return Text(provider.errorMessage!);
              }

              return DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Select City',
                ),
                value: selectedCityId,
                hint: const Text('Please choose a city'),
                isExpanded: true,
                onChanged: (String? newValue) {
                  setState(() {
                    selectedCityId = newValue;
                  });
                  print("Selected City ID: $newValue");
                },
                items: provider.cities.map<DropdownMenuItem<String>>((CityData city) {
                  return DropdownMenuItem<String>(
                    value: city.did,
                    child: Text(city.districtName ?? 'Unknown'),
                  );
                }).toList(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a city';
                  }
                  return null;
                },
              );
            },
          ),

          SizedBox(height: 10,),
          Consumer<VendorRegistrationProvider>(
            builder: (context, provider, child) {
              if (provider.categoryData == null) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }

              return DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'Select Category',
                  border: OutlineInputBorder(),
                ),
                value: provider.selectedCategory,
                items: provider.categoryData?.data
                    ?.map((category) => DropdownMenuItem(
                  value: category.adminCid,
                  child: Text(category.adminCatname ?? ''),
                ))
                    ?.toList() ??
                    [],
                onChanged: (value) {
                  provider.selectedCategory = value;
                  provider.notifyListeners();
                },
              );
            },
          ),




          const SizedBox(height: 32),

          const SizedBox(height: 20),
          const SizedBox(height: 16),
          _buildTextField('Email Address', emailController, prefixIcon: Icons.email),
          const SizedBox(height: 16),
          _buildTextField('Name', nameController, prefixIcon: Icons.account_circle),
          const SizedBox(height: 16),
          _buildTextField('Mobile Number', mobileController, prefixIcon: Icons.phone),
          const SizedBox(height: 16),
          _buildTextField('Password', passwordController, prefixIcon: Icons.lock, isPassword: true),

          const SizedBox(height: 32),
          Consumer<VendorRegistrationProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              return MainAppButton(
                text: 'Submit',
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final String name = nameController.text.trim();
                    final String number = mobileController.text.trim();
                    final String email = emailController.text.trim();
                    final String password = passwordController.text.trim();
                    final String? state = selectedStateId;
                    final String? district = selectedCityId;
                    final String? category = provider.selectedCategory;

                    if (state == null || district == null || category == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please fill all dropdown fields')),
                      );
                      return;
                    }

                    try {
                      await provider.vendorRegister(
                        name: name,
                        number: number,
                        email: email,
                        password: password,
                        state: state,
                        district: district,
                        categoryId: category,
                      );

                      // Check registration status after the API call
                      if (provider.registrationStatus == RegistrationStatus.success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Registration successful!')),
                        );
                        // Move to next step only on successful registration
                        provider.nextStep();
                      } else if (provider.errorMessage != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(provider.errorMessage!)),
                        );
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('An error occurred: ${e.toString()}')),
                      );
                    }
                  }
                },
              );
            },
          ),

        ],
      ),
    );
  }


  //-------------------------------Step 2------------------------
  Widget stepTwo() {
    final provider = Provider.of<VendorRegistrationProvider>(context);

    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Complete Your Profile',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 24),

          // Social Media Section
          _buildSocialMediaSection(),

          const SizedBox(height: 24),

          // Specializations Section
          _buildSpecializationsSection(provider),

          const SizedBox(height: 24),

          // About Section
          _buildAboutSection(),

          const SizedBox(height: 24),

          // Image Picker Section
          GestureDetector(
            onTap: () => _showImagePickerDialog(context),
            child: Container(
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
              child: Center(
                child: Text('Picke Image'),
              ),
            ),
          ),

          const SizedBox(height: 24),

          Consumer<VendorRegistrationProvider>(
            builder: (context, provider, child) {
              if (provider.isLoadingStepTwo) {
                return const Center(child: CircularProgressIndicator());
              }

              return Column(
                children: [
                  if (provider.stepTwoError != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        provider.stepTwoError!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  MainAppButton(
                    text: 'Submit',
                    onPressed: () async {
                      final success = await provider.registerVendorStepTwo(
                        vendorId: 'YOUR_VENDOR_ID', // Get this from previous step
                        instagram: instagramController.text,
                        facebook: facebookController.text,
                        youtube: youtubeController.text,
                        twitter: twitterController.text,
                        aboutYou: aboutYouController.text,
                      );

                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Profile updated successfully!')),
                        );
                        provider.nextStep(); // Move to next step only on success
                      } else if (provider.stepTwoError != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(provider.stepTwoError!)),
                        );
                      }
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSocialMediaSection() {
    final TextEditingController instagramController = TextEditingController();
    final TextEditingController facebookController = TextEditingController();
    final TextEditingController twitterController = TextEditingController();
    final TextEditingController youtubeController = TextEditingController();
    final TextEditingController aboutYouController = TextEditingController();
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
            'Social Media Links',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF34495E),
            ),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            label: "Instagram",
            controller: instagramController,
            prefixIcon: const Icon(Icons.camera_alt, color: Color(0xFF405DE6)),
          ),
          const SizedBox(height: 12),
          CustomTextField(
            label: "Facebook",
            controller: facebookController,
            prefixIcon: const Icon(Icons.facebook, color: Color(0xFF1877F2)),
          ),
          const SizedBox(height: 12),
          CustomTextField(
            label: "Twitter",
            controller: twitterController,
            prefixIcon: const Icon(Icons.flutter_dash, color: Color(0xFF1DA1F2)),
          ),
          const SizedBox(height: 12),
          CustomTextField(
            label: "YouTube",
            controller: youtubeController,
            prefixIcon: const Icon(Icons.play_circle_filled, color: Color(0xFFFF0000)),
          ),
        ],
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

  Widget _buildAboutSection() {
    final TextEditingController aboutYouController = TextEditingController();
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
            'About You',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF34495E),
            ),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            label: "Tell us about yourself",
            controller: aboutYouController,
            prefixIcon: const Icon(Icons.person, color: Color(0xFF9B59B6)),
          ),
        ],
      ),
    );
  }

  void _showImagePickerDialog(BuildContext context) {
    final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Take a Photo'),
              onTap: () {
                provider.pickImage(ImageSource.camera);
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Choose from Gallery'),
              onTap: () {
                provider.pickImage(ImageSource.gallery);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }


//---------Step 3 -----------------------------------------
  Widget stepThree() {


    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Complete Your Registration',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 24),

                // Existing form fields remain the same...
                TextFormField(
                  controller: _vendorIdController,
                  decoration: const InputDecoration(
                    labelText: 'Vendor ID',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter vendor ID';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _panController,
                  decoration: const InputDecoration(
                    labelText: 'PAN Number',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.credit_card),
                  ),
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return 'Please enter PAN number';
                  //   }
                  //   if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(value)) {
                  //     return 'Please enter a valid PAN number';
                  //   }
                  //   return null;
                  // },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _aadhaarController,
                  decoration: const InputDecoration(
                    labelText: 'Aadhaar Number',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.credit_card),
                  ),
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return 'Please enter Aadhaar number';
                  //   }
                  //   if (!RegExp(r'^\d{12}$').hasMatch(value)) {
                  //     return 'Please enter a valid 12-digit Aadhaar number';
                  //   }
                  //   return null;
                  // },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _priceController,
                  decoration: const InputDecoration(
                    labelText: 'Price',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.currency_rupee),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter price';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Please enter a valid price';
                    }
                    return null;
                  },
                ),

                if (provider.error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      provider.error!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                const SizedBox(height: 24),

                provider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : MainAppButton(
                  text: 'Submit',
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final success = await provider.vendorRegisterStepThree(
                        vendorId: _vendorIdController.text,
                        panNo: _panController.text,
                        aadhaarNo: _aadhaarController.text,
                        price: _priceController.text,
                      );

                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Registration completed successfully!')),
                        );
                        provider.nextStep(); // Move to next step only on success
                      } else if (provider.error != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(provider.error!)),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  //---------Step 4 -----------------------------------------

  Widget stepFour() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(onPressed: (){
          Get.to(ShowPlanDataStepFour());
        }, child: Text('data'))
      ],
    );
  }




  List<Widget> buildFeaturesList(Data plan) {
    final features = [
      plan.s0,
      plan.s1,
      plan.s2,
      plan.s3,
      plan.s4,
      plan.s5,
      plan.s6,
    ].where((feature) => feature != null && feature.isNotEmpty).toList();

    return features.map((feature) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(feature!, style: const TextStyle(fontSize: 16))),
        ],
      ),
    )).toList();
  }





  Widget _buildStepContent(int step) {
    switch (step) {
      case 0:
        return stepOne();
      case 1:
        return stepTwo();
      case 2:
        return stepThree();
      case 3:
        return stepFour();
      default:
        return const SizedBox.shrink();
    }
  }

  // bool _validateCurrentStep(int step) {
  //   switch (step) {
  //     case 0:
  //       return _formKey.currentState?.validate() ?? false;
  //     case 1:
  //     // Add validation for step 2
  //     stepTwo();
  //       return true;
  //     case 2:
  //     // Add validation for step 3
  //     stepThree();
  //       return true;
  //     case 3:
  //       stepFour();
  //     // Add validation for step 4
  //       return true;
  //     default:
  //       return false;
  //   }
  // }
  //
  // void _submitForm() async {
  //   final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
  //
  //   if (_formKey.currentState!.validate()) {
  //     final String name = nameController.text.trim();
  //     final String number = mobileController.text.trim();
  //     final String email = emailController.text.trim();
  //     final String password = passwordController.text.trim();
  //     final String? state = selectedStateId;
  //     final String? district = selectedCityId;
  //     final String? category = provider.selectedCategory;
  //
  //     if (state == null || district == null || category == null) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text('Please fill all dropdown fields')),
  //       );
  //       return;
  //     }
  //
  //     await provider.vendorRegister(
  //       name: name,
  //       number: number,
  //       email: email,
  //       password: password,
  //       state: state,
  //       district: district,
  //       categoryId: category,
  //     );
  //
  //     if (provider.errorMessage != null) {
  //       // Show error message if registration fails
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text(provider.errorMessage!)),
  //       );
  //     } else {
  //       // Show success message after successful registration
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text('Registration successful!')),
  //       );
  //     }
  //   }
  // }


}
