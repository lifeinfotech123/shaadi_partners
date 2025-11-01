import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/city_data.dart';
import '../../model/get_data_by_vendorID.dart';
import '../../model/state_data.dart';
import '../../provider/vendor_registration_provider.dart';

//
// class VendorEditProfile extends StatefulWidget {
//   const VendorEditProfile({super.key});
//
//   @override
//   _VendorEditProfileState createState() => _VendorEditProfileState();
// }
//
// class _VendorEditProfileState extends State<VendorEditProfile> {
//   int _currentStep = 0;
//   final _formKey = GlobalKey<FormState>();
//
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController numberController = TextEditingController();
//   // final TextEditingController passwordController = TextEditingController();
//   final TextEditingController panController = TextEditingController();
//   final TextEditingController addharController = TextEditingController();
//   final TextEditingController aboutYouController = TextEditingController();
//   final TextEditingController instagramController = TextEditingController();
//   final TextEditingController facebookController = TextEditingController();
//   final TextEditingController youtubeController = TextEditingController();
//   final TextEditingController twitterController = TextEditingController();
//   final TextEditingController priceController = TextEditingController();
//
//   String? selectedCategory;
//   String? selectedCity;
//   String? selectedStateId;
//   Set<String> selectedCategories = {};
//   String? vendorID;
//   late Future<void> _initializationFuture;
//
//   @override
//   void initState() {
//     super.initState();
//     _initializationFuture = _initializeData();
//   }
//
//   Future<void> _initializeData() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     vendorID = prefs.getString('vendor_id');
//     if (vendorID == null || vendorID!.isEmpty) {
//       print("Error: Vendor ID not found");
//       return;
//     }
//     final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
//     await provider.getDetailByVendorId(vendorID!);
//     Provider.of<VendorRegistrationProvider>(context, listen: false).fetchStateData();
//     Provider.of<VendorRegistrationProvider>(context, listen: false).fetchCityData("1");
//     if (selectedStateId != null) {
//       await provider.fetchCityData(selectedStateId!);
//     }
//     _populateFields(provider.getDataByVendorID);
//   }
//
//   void _populateFields(GetDataByVendorID? vendorData) {
//     if (vendorData == null) return;
//
//     setState(() {
//       nameController.text = vendorData.data?.name ?? '';
//       numberController.text = vendorData.data?.number ?? '';
//       // passwordController.text = '';
//       panController.text = vendorData.data?.pan ?? '';
//       addharController.text = vendorData.data?.addhar ?? '';
//       aboutYouController.text = vendorData.data?.aboutYou ?? '';
//       instagramController.text = vendorData.data?.instagram ?? '';
//       facebookController.text = vendorData.data?.facebook ?? '';
//       youtubeController.text = vendorData.data?.youtube ?? '';
//       twitterController.text = vendorData.data?.twitter ?? '';
//       priceController.text = vendorData.data?.price ?? '';
//
//       selectedCategory = vendorData.data?.categoryId;
//       selectedStateId = vendorData.data?.state;
//       selectedCity = vendorData.data?.districtName;
//       if (selectedStateId != null) {
//         Provider.of<VendorRegistrationProvider>(context, listen: false)
//             .fetchCityData(selectedStateId!);
//       }
//       selectedCategories = (vendorData.data?.categoryId ?? '').split(',').toSet();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<VendorRegistrationProvider>(context);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Edit Profile"),
//         backgroundColor: Colors.pinkAccent,
//         foregroundColor: Colors.white,
//         elevation: 4,
//       ),
//       body: FutureBuilder(
//         future: _initializationFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 Column(
//                   children: [
//
//                   ],
//                 ),
//                 Form(
//                   key: _formKey,
//                   child: Stepper(
//                     type: StepperType.vertical,
//                     currentStep: _currentStep,
//                     physics: const ClampingScrollPhysics(),
//                     onStepContinue: () {
//                       if (_currentStep < 3) {
//                         setState(() {
//                           _currentStep += 1;
//                         });
//                       } else {
//                         // ✅ Call the submit function when last step is reached
//                         _submitForm(Provider.of<VendorRegistrationProvider>(context, listen: false));
//                       }
//                     },
//
//                     onStepCancel: () {
//                       if (_currentStep > 0) {
//                         setState(() {
//                           _currentStep -= 1;
//                         });
//                       }
//                     },
//                     steps: [
//                       Step(
//                         title: const Text('Personal Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                         content: Column(
//                           children: [
//                             _buildTextField(nameController, 'Full Name', Icons.person),
//                             _buildTextField(numberController, 'Phone Number', Icons.phone),
//                             // _buildTextField(passwordController, 'Password', Icons.lock, obscureText: true),
//                             _buildTextField(panController, 'PAN Card Number', Icons.credit_card),
//                             _buildTextField(addharController, 'Aadhar Card Number', Icons.credit_card),
//                           ],
//                         ),
//                         isActive: _currentStep >= 0,
//                       ),
//                       Step(
//                         title: const Text('Category & Location', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                         content: Column(
//                           children: [
//                             _buildDropdown('Select Category', selectedCategory, provider.categoryData?.data?.map((category) {
//                               return DropdownMenuItem(
//                                 value: category.adminCid,
//                                 child: Text(category.adminCatname ?? ''),
//                               );
//                             }).toList(), (value) {
//                               setState(() {
//                                 selectedCategory = value;
//                               });
//                             }),
//                             const SizedBox(height: 16),
//                             Consumer<VendorRegistrationProvider>(
//                               builder: (context, provider, child) {
//                                 // Debugging: Print states and selectedStateId
//                                 print("States: ${provider.states.length}, Selected State: $selectedStateId");
//
//                                 return DropdownButtonFormField<String>(
//                                   decoration: const InputDecoration(
//                                     border: OutlineInputBorder(),
//                                     labelText: 'Select State',
//                                     prefixIcon: Icon(Icons.location_city),
//                                   ),
//                                   value: selectedStateId,
//                                   hint: Text(selectedStateId ?? 'Select a state'), // Handle null case
//                                   isExpanded: true,
//                                   onChanged: (String? newValue) async {
//                                     if (newValue != null) {
//                                       setState(() {
//                                         selectedStateId = newValue;
//                                         selectedCity = null; // Reset city when state changes
//                                       });
//                                       await provider.fetchCityData(newValue); // Fetch cities for the selected state
//                                     }
//                                   },
//                                   items: provider.states.map<DropdownMenuItem<String>>((state) {
//                                     return DropdownMenuItem<String>(
//                                       value: state.sid,
//                                       child: Text(state.stateName ?? 'Unknown State'),
//                                     );
//                                   }).toList(),
//                                 );
//                               },
//                             ),
//                             const SizedBox(height: 16),
//                             Consumer<VendorRegistrationProvider>(
//                               builder: (context, provider, child) {
//                                 // Debugging: Print cities and selectedCity
//                                 print("Cities: ${provider.cities.length}, Selected City: $selectedCity");
//
//                                 return DropdownButtonFormField<String>(
//                                   decoration: const InputDecoration(
//                                     border: OutlineInputBorder(),
//                                     labelText: 'Select City',
//                                     prefixIcon: Icon(Icons.location_on),
//                                   ),
//                                   value: selectedCity,
//                                   hint: Text(selectedCity ?? 'Select a city'), // Handle null case
//                                   isExpanded: true,
//                                   onChanged: (String? newValue) {
//                                     if (newValue != null) {
//                                       setState(() {
//                                         selectedCity = newValue;
//                                       });
//                                     }
//                                   },
//                                   items: provider.cities.map<DropdownMenuItem<String>>((city) {
//                                     return DropdownMenuItem<String>(
//                                       value: city.districtName,
//                                       child: Text(city.districtName ?? 'Unknown City'),
//                                     );
//                                   }).toList(),
//                                 );
//                               },
//                             ),
//                             // const SizedBox(height: 16),
//                             _buildStateDropdown(),
//                             const SizedBox(height: 16),
//                             _buildCityDropdown(),
//                           ],
//                         ),
//                         isActive: _currentStep >= 1,
//                       ),
//                       Step(
//                         title: const Text('Social and Interests', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                         content: Column(
//                           children: [
//                             _buildTextField(aboutYouController, 'About You', Icons.info),
//                           ],
//                         ),
//                         isActive: _currentStep >= 2,
//                       ),
//                       Step(
//                         title: const Text('Social Media & Pricing', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                         content: Column(
//                           children: [
//                             _buildTextField(instagramController, 'Instagram URL', Icons.link),
//                             _buildTextField(facebookController, 'Facebook URL', Icons.link),
//                             _buildTextField(youtubeController, 'YouTube URL', Icons.link),
//                             _buildTextField(twitterController, 'Twitter URL', Icons.link),
//                             _buildTextField(priceController, 'Price', Icons.attach_money),
//                           ],
//                         ),
//                         isActive: _currentStep >= 3,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool obscureText = false}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 16),
//       child: TextFormField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           filled: true,
//           fillColor: Colors.grey[200],
//           prefixIcon: Icon(icon),
//         ),
//         obscureText: obscureText,
//         validator: (value) {
//           if (value == null || value.isEmpty) {
//             return 'This field is required';
//           }
//           return null;
//         },
//       ),
//     );
//   }
//
//   Widget _buildDropdown(String label, String? value, List<DropdownMenuItem<String>>? items, ValueChanged<String?>? onChanged) {
//     return DropdownButtonFormField<String>(
//       decoration: InputDecoration(
//         labelText: label,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         filled: true,
//         fillColor: Colors.grey[200],
//         prefixIcon: Icon(Icons.category),
//       ),
//       value: value,
//       items: items ?? [],
//       onChanged: onChanged,
//       isExpanded: true,
//     );
//   }
//
//   Widget _buildStateDropdown() {
//     return Consumer<VendorRegistrationProvider>(
//       builder: (context, provider, child) {
//         if (provider.states.isEmpty) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         // Verify if selectedStateId exists in items
//         final bool hasValidSelection = provider.states
//             .any((state) => state.sid == selectedStateId);
//
//         if (!hasValidSelection) {
//           selectedStateId = null; // Reset if invalid
//         }
//
//         return DropdownButtonFormField<String>(
//           decoration: const InputDecoration(
//             border: OutlineInputBorder(),
//             labelText: 'Select State',
//             prefixIcon: Icon(Icons.location_city),
//           ),
//           value: selectedStateId,
//           hint: const Text('Select a state'),
//           isExpanded: true,
//           onChanged: (String? newValue) async {
//             setState(() {
//               selectedStateId = newValue;
//               selectedCity = null; // Reset city when state changes
//             });
//             if (newValue != null) {
//               await provider.fetchCityData(newValue);
//             }
//           },
//           items: provider.states.map<DropdownMenuItem<String>>((state) {
//             return DropdownMenuItem<String>(
//               value: state.sid,
//               child: Text(state.stateName ?? 'Unknown State'),
//             );
//           }).toList(),
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please select a state';
//             }
//             return null;
//           },
//         );
//       },
//     );
//   }
//
//   Widget _buildCityDropdown() {
//     return Consumer<VendorRegistrationProvider>(
//       builder: (context, provider, child) {
//         if (selectedStateId == null) {
//           return const SizedBox();
//         }
//
//         if (provider.cities.isEmpty) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         // Verify if selectedCity exists in items
//         final bool hasValidSelection = provider.cities
//             .any((city) => city.districtName == selectedCity);
//
//         if (!hasValidSelection) {
//           selectedCity = null; // Reset if invalid
//         }
//
//         return DropdownButtonFormField<String>(
//           decoration: const InputDecoration(
//             border: OutlineInputBorder(),
//             labelText: 'Select City',
//             prefixIcon: Icon(Icons.location_on),
//           ),
//           value: selectedCity,
//           hint: const Text('Select a city'),
//           isExpanded: true,
//           onChanged: (String? newValue) {
//             setState(() {
//               selectedCity = newValue;
//             });
//           },
//           items: provider.cities.map<DropdownMenuItem<String>>((city) {
//             return DropdownMenuItem<String>(
//               value: city.districtName,
//               child: Text(city.districtName ?? 'Unknown City'),
//             );
//           }).toList(),
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please select a city';
//             }
//             return null;
//           },
//         );
//       },
//     );
//   }
//
//
//   Future<void> _submitForm(VendorRegistrationProvider provider) async {
//     Map<String, String> formData = {
//       'name': nameController.text,
//       'number': numberController.text,
//       // 'password': passwordController.text,
//       'pan': panController.text,
//       'addhar': addharController.text,
//       'state': selectedStateId ?? '',
//       'category_id': selectedCategory ?? '',
//       'district_name': selectedCity ?? '',
//       'about_you': aboutYouController.text,
//       'interests': selectedCategories.join(','), // Joining multiple categories
//       'instagram': instagramController.text,
//       'facebook': facebookController.text,
//       'youtube': youtubeController.text,
//       'twitter': twitterController.text,
//       'price': priceController.text,
//     };
//     await provider.updateVendorProfile(context, formData);
//   }
// }
//


class VendorEditProfile extends StatefulWidget {
  const VendorEditProfile({super.key});

  @override
  _VendorEditProfileState createState() => _VendorEditProfileState();
}

class _VendorEditProfileState extends State<VendorEditProfile> {
  int _currentStep = 0;
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController panController = TextEditingController();
  final TextEditingController addharController = TextEditingController();
  final TextEditingController aboutYouController = TextEditingController();
  final TextEditingController instagramController = TextEditingController();
  final TextEditingController facebookController = TextEditingController();
  final TextEditingController youtubeController = TextEditingController();
  final TextEditingController twitterController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  String? selectedCategory;
  String? selectedCity;
  String? selectedStateId;
  Set<String> selectedCategories = {};
  String? vendorID;
  late Future<void> _initializationFuture;

  @override
  void initState() {
    super.initState();
    _initializationFuture = _initializeData();
  }

  Future<void> _initializeData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      vendorID = prefs.getString('vendor_id');
      if (vendorID == null || vendorID!.isEmpty) {
        print("Error: Vendor ID not found");
        return;
      }

      final provider = Provider.of<VendorRegistrationProvider>(context, listen: false);
      await provider.getDetailByVendorId(vendorID!);
      await provider.fetchStateData();

      if (provider.getDataByVendorID?.data?.state != null) {
        await provider.fetchCityData(provider.getDataByVendorID!.data!.state!);
      }

      _populateFields(provider.getDataByVendorID);
    } catch (e) {
      print("Error initializing data: $e");
    }
  }

  void _populateFields(GetDataByVendorID? vendorData) {
    if (vendorData?.data == null) return;

    setState(() {
      nameController.text = vendorData?.data?.name ?? '';
      numberController.text = vendorData?.data?.number ?? '';
      panController.text = vendorData?.data?.pan ?? '';
      addharController.text = vendorData?.data?.addhar ?? '';
      aboutYouController.text = vendorData?.data?.aboutYou ?? '';
      instagramController.text = vendorData?.data?.instagram ?? '';
      facebookController.text = vendorData?.data?.facebook ?? '';
      youtubeController.text = vendorData?.data?.youtube ?? '';
      twitterController.text = vendorData?.data?.twitter ?? '';
      priceController.text = vendorData?.data?.price ?? '';

      selectedCategory = vendorData?.data?.categoryId;
      selectedStateId = vendorData?.data?.state;
      selectedCity = vendorData?.data?.districtName;
    });
  }

  Widget _buildStateDropdown() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.states.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // Create unique items based on state ID
        final items = provider.states.map<DropdownMenuItem<String>>((state) {
          return DropdownMenuItem<String>(
            value: state.sid,
            child: Text(state.stateName ?? 'Unknown State'),
          );
        }).toList();

        // Validate selectedStateId exists in items
        final bool isValidState = items.any((item) => item.value == selectedStateId);
        if (!isValidState) {
          selectedStateId = null;
        }

        return DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Select State',
            prefixIcon: Icon(Icons.location_city),
          ),
          value: selectedStateId,
          hint: const Text('Select a state'),
          isExpanded: true,
          items: items,
          onChanged: (String? newValue) async {
            setState(() {
              selectedStateId = newValue;
              selectedCity = null; // Reset city when state changes
            });
            if (newValue != null) {
              await provider.fetchCityData(newValue);
            }
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select a state';
            }
            return null;
          },
        );
      },
    );
  }

  Widget _buildCityDropdown() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (selectedStateId == null) {
          return const SizedBox();
        }

        if (provider.cities.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // Create unique items based on district name
        final items = provider.cities.map<DropdownMenuItem<String>>((city) {
          final districtName = city.districtName ?? 'Unknown City';
          return DropdownMenuItem<String>(
            value: districtName,
            child: Text(districtName),
          );
        }).toList();

        // Validate selectedCity exists in items
        final bool isValidCity = items.any((item) => item.value == selectedCity);
        if (!isValidCity) {
          selectedCity = null;
        }

        return DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Select City',
            prefixIcon: Icon(Icons.location_on),
          ),
          value: selectedCity,
          hint: const Text('Select a city'),
          isExpanded: true,
          items: items,
          onChanged: (String? newValue) {
            setState(() {
              selectedCity = newValue;
            });
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select a city';
            }
            return null;
          },
        );
      },
    );
  }

  Widget _buildCategoryDropdown() {
    return Consumer<VendorRegistrationProvider>(
      builder: (context, provider, child) {
        if (provider.categoryData?.data == null) {
          return const Center(child: CircularProgressIndicator());
        }

        // Create unique items based on category ID
        final items = provider.categoryData!.data!.map<DropdownMenuItem<String>>((category) {
          return DropdownMenuItem<String>(
            value: category.adminCid,
            child: Text(category.adminCatname ?? 'Unknown Category'),
          );
        }).toList();

        // Validate selectedCategory exists in items
        final bool isValidCategory = items.any((item) => item.value == selectedCategory);
        if (!isValidCategory) {
          selectedCategory = null;
        }

        return DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Select Category',
            prefixIcon: Icon(Icons.category),
          ),
          value: selectedCategory,
          hint: const Text('Select a category'),
          isExpanded: true,
          items: items,
          onChanged: (String? newValue) {
            setState(() {
              selectedCategory = newValue;
            });
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select a category';
            }
            return null;
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: FutureBuilder(
        future: _initializationFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Stepper(
                type: StepperType.vertical,
                currentStep: _currentStep,
                physics: const ClampingScrollPhysics(),
                onStepContinue: () {
                  if (_currentStep < 3) {
                    setState(() {
                      _currentStep += 1;
                    });
                  } else {
                    _submitForm(Provider.of<VendorRegistrationProvider>(context, listen: false));
                  }
                },
                onStepCancel: () {
                  if (_currentStep > 0) {
                    setState(() {
                      _currentStep -= 1;
                    });
                  }
                },
                steps: [
                  Step(
                    title: const Text('Personal Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    content: Column(
                      children: [
                        _buildTextField(nameController, 'Full Name', Icons.person),
                        _buildTextField(numberController, 'Phone Number', Icons.phone),
                        _buildTextField(panController, 'PAN Card Number', Icons.credit_card),
                        _buildTextField(addharController, 'Aadhar Card Number', Icons.credit_card),
                      ],
                    ),
                    isActive: _currentStep >= 0,
                  ),
                  Step(
                    title: const Text('Category & Location', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    content: Column(
                      children: [
                        _buildCategoryDropdown(),
                        const SizedBox(height: 16),
                        _buildStateDropdown(),
                        const SizedBox(height: 16),
                        _buildCityDropdown(),
                      ],
                    ),
                    isActive: _currentStep >= 1,
                  ),
                  Step(
                    title: const Text('About You', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    content: Column(
                      children: [
                        _buildTextField(aboutYouController, 'About You', Icons.info),
                      ],
                    ),
                    isActive: _currentStep >= 2,
                  ),
                  Step(
                    title: const Text('Social Media & Pricing', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    content: Column(
                      children: [
                        _buildTextField(instagramController, 'Instagram URL', Icons.link),
                        _buildTextField(facebookController, 'Facebook URL', Icons.link),
                        _buildTextField(youtubeController, 'YouTube URL', Icons.link),
                        _buildTextField(twitterController, 'Twitter URL', Icons.link),
                        _buildTextField(priceController, 'Price', Icons.attach_money),
                      ],
                    ),
                    isActive: _currentStep >= 3,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool obscureText = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.grey[200],
          prefixIcon: Icon(icon),
        ),
        obscureText: obscureText,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'This field is required';
          }
          return null;
        },
      ),
    );
  }

  Future<void> _submitForm(VendorRegistrationProvider provider) async {

      Map<String, String> formData = {
        'name': nameController.text,
        'number': numberController.text,
        'pan': panController.text,
        'addhar': addharController.text,
        'state': selectedStateId ?? '',
        'category_id': selectedCategory ?? '',
        'district_name': selectedCity ?? '',
        'about_you': aboutYouController.text,
        'interests': selectedCategories.join(','),
        'instagram': instagramController.text,
        'facebook': facebookController.text,
        'youtube': youtubeController.text,
        'twitter': twitterController.text,
        'price': priceController.text,
      };
      await provider.updateVendorProfile(context, formData);

  }
}