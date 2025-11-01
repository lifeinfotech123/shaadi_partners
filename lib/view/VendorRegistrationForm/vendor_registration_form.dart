
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart'as http;
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:progress_stepper/progress_stepper.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/provider/payment_provider.dart';
import 'package:shadi_flutter_master/view/VendorRegistrationForm/showPlanDataStepFour.dart';
import 'package:shadi_flutter_master/widgets/primary_button.dart';
import '../../model/city_data.dart';
import '../../model/state_data.dart';
import '../../provider/vendor_registration_provider.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/main_app_button.dart';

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
      Provider.of<PaymentProvider>(context, listen: false)
          .fetchVendorPlanStepFour();
      // Provider.of<VendorRegistrationProvider>(context, listen: false).fetchSubCategories(selectedCategory!);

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
        title: const Text('Vendor Registration',style: TextStyle(color: Colors.white),),
       automaticallyImplyLeading: false,
        // actions: [IconButton(onPressed: (){
        //   Get.to(Demo());
        // }, icon: Icon(Icons.add_box))],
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
            // BeautifulStepper(
            //   currentStep: 0,
            //   stepCount: 4,
            //   activeColor: Colors.pinkAccent,
            //   backgroundColor: Colors.grey[100],
            // ),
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





  Widget _buildTextField(
      String label,
      TextEditingController controller, {
        bool isPassword = false,
        IconData? prefixIcon,
        TextInputType keyboardType = TextInputType.text,
        List<TextInputFormatter>? inputFormatters,
        String? Function(String?)? validator,
      }) {
    return CustomTextField(
      controller: controller,
      label: label,
      // isPassword: isPassword,
      // prefixIcon: prefixIcon,
      keyboardType: keyboardType,
      // inputFormatters: inputFormatters,
      validator: validator,
    );
  }



  //-------------------------------Step 1------------------------
  Widget stepOne() {
    final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
              }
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
                },
                items: provider.cities.map<DropdownMenuItem<String>>((CityData city) {
                  return DropdownMenuItem<String>(
                    value: city.districtName,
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

          const SizedBox(height: 10),

          Consumer<VendorRegistrationProvider>(
            builder: (context, provider, child) {
              if (provider.categoryData == null) {
                return const Center(child: CircularProgressIndicator());
              }
              return DropdownButtonFormField<String>(
                decoration: const InputDecoration(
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
                  provider.fetchSubCategories(value!);
                  provider.notifyListeners();
                },
              );
            },
          ),

          const SizedBox(height: 32),

          _buildTextField(
            'Email Address',
            emailController,
            prefixIcon: Icons.email,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter an email';
              }
              final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
              if (!emailRegex.hasMatch(value)) {
                return 'Enter a valid email address';
              }
              return null;
            },
          ),

          const SizedBox(height: 16),

          _buildTextField('Name', nameController, prefixIcon: Icons.account_circle),

          const SizedBox(height: 16),

          // _buildTextField(
          //   'Mobile Number',
          //   mobileController,
          //   prefixIcon: Icons.phone,
          //   keyboardType: TextInputType.number,
          //   inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          //   validator: (value) {
          //     if (value == null || value.isEmpty) {
          //       return 'Please enter a mobile number';
          //     }
          //     if (value.length != 10) {
          //       return 'Mobile number must be 10 digits';
          //     }
          //     return null;
          //   },
          // ),
          CustomTextField(label: 'Mobile No', controller: mobileController,
    validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter a mobile number';
        }
        if (value.length != 10) {
          return 'Mobile number must be 10 digits';
        }
        return null;
      },
            prefixIcon:Icon(Icons.phone,color: Colors.pink.shade200,),
              keyboardType: TextInputType.number,
              // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),

          const SizedBox(height: 16),

          _buildTextField(
            'Password',
            passwordController,
            prefixIcon: Icons.lock,
            isPassword: true,
          ),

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

                      if (provider.registrationStatus == RegistrationStatus.success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Registration successful!')),
                        );
                        provider.nextStep();
                      } else if (provider.errorMessage != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(provider.errorMessage!)),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Email or Number Might be Existing')),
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
          Consumer<VendorRegistrationProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (provider.errorMessage != null && provider.errorMessage!.isNotEmpty) {
                return Center(child: Text('Error: ${provider.errorMessage}'));
              } else {
                return _buildSpecializationsSection(provider);
              }
            },
          ),
          const SizedBox(height: 24),

          // About Section
          _buildAboutSection(),

          const SizedBox(height: 24),

          // Image Picker Section
        GestureDetector(
          onTap: () => _showImagePickerDialog(context),
          child: Container(
            padding: const EdgeInsets.all(30),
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
              child: Consumer<VendorRegistrationProvider>(
                builder: (context, provider, child) {
                  if (kIsWeb) {
                    // Show image for web platform
                    if (provider.webImageUrl != null) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          provider.webImageUrl!,
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      );
                    }
                  } else {
                    // Show image for mobile platforms
                    if (provider.selectedImage != null) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          File(provider.selectedImage!.path),
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      );
                    }
                  }

                  // Show placeholder when no image is selected
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.add_photo_alternate,
                        size: 50,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Upload Your Profile Photo',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  );
                },
              ),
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
                        instagram: instagramController.text,
                        facebook: facebookController.text,
                        youtube: youtubeController.text,
                        twitter: twitterController.text,
                        aboutYou: aboutYouController.text,
                      );

                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Profile updated successfully!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                        provider.nextStep(); // Move to next step only on success
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(provider.stepTwoError ?? 'An unknown error occurred.'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  )

                ],
              );
            },
          ),
        ],
      ),
    );
  }




  final RegExp urlRegex = RegExp(
    r'^(https?:\/\/)?(www\.)?([a-zA-Z0-9-]+\.)+[a-zA-Z]{2,}(\/\S*)?$',
  );

  Widget _buildSocialMediaSection() {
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

          // Instagram
          _buildValidatedTextField(
            label: "Instagram",
            controller: instagramController,
            prefixIcon: const Icon(Icons.camera_alt, color: Color(0xFF405DE6)),
          ),
          const SizedBox(height: 12),

          // Facebook
          _buildValidatedTextField(
            label: "Facebook",
            controller: facebookController,
            prefixIcon: const Icon(Icons.facebook, color: Color(0xFF1877F2)),
          ),
          const SizedBox(height: 12),

          // Twitter
          _buildValidatedTextField(
            label: "Twitter",
            controller: twitterController,
            prefixIcon: const Icon(Icons.flutter_dash, color: Color(0xFF1DA1F2)),
          ),
          const SizedBox(height: 12),

          // YouTube
          _buildValidatedTextField(
            label: "YouTube",
            controller: youtubeController,
            prefixIcon: const Icon(Icons.play_circle_filled, color: Color(0xFFFF0000)),
          ),
        ],
      ),
    );
  }

// Helper function to create validated text fields
  Widget _buildValidatedTextField({
    required String label,
    required TextEditingController controller,
    required Widget prefixIcon,
  }) {
    return CustomTextField(
      label: label,
      controller: controller,
      prefixIcon: prefixIcon,
      keyboardType: TextInputType.url,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter a URL for $label';
        }
        if (!urlRegex.hasMatch(value)) {
          return 'Enter a valid URL starting with http:// or https:// or www.';
        }
        return null;
      },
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
            'Select Yours Services',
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
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter details about yourself';
              }
              return null;
            },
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

                TextFormField(
                  controller: _panController,
                  decoration: const InputDecoration(
                    labelText: 'PAN Number',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.credit_card),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter PAN number';
                    }
                    if (value.length != 10) {
                      return 'PAN number must be exactly 10 characters';
                    }
                    if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$').hasMatch(value)) {
                      return 'Invalid PAN format (e.g., ABCDE1234F)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _aadhaarController,
                  decoration: const InputDecoration(
                    labelText: 'Aadhaar Number',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.credit_card),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Aadhaar number';
                    }
                    if (value.length != 12) {
                      return 'Aadhaar number must be exactly 12 digits';
                    }
                    if (!RegExp(r'^\d{12}$').hasMatch(value)) {
                      return 'Invalid Aadhaar format (only numbers allowed)';
                    }
                    return null;
                  },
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
        // ElevatedButton(onPressed: (){
        //   Get.to(ShowPlanDataStepFour());
        // }, child: Text('data'))

        PrimaryButton(text: 'Get The Plan',
        onPressed: (){
          Get.to(ShowPlanDataStepFour(),);
        },
        )
      ],
    );
  }




  // List<Widget> buildFeaturesList(Data plan) {
  //   final features = [
  //     plan.s0,
  //     plan.s1,
  //     plan.s2,
  //     plan.s3,
  //     plan.s4,
  //     plan.s5,
  //     plan.s6,
  //   ].where((feature) => feature != null && feature.isNotEmpty).toList();
  //
  //   return features.map((feature) => Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 4),
  //     child: Row(
  //       children: [
  //         const Icon(Icons.check_circle, color: Colors.green, size: 20),
  //         const SizedBox(width: 8),
  //         Expanded(child: Text(feature!, style: const TextStyle(fontSize: 16))),
  //       ],
  //     ),
  //   )).toList();
  // }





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



}
