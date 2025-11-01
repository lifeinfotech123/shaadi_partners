import 'dart:convert';
import 'dart:io';

import 'package:cool_alert/cool_alert.dart';
import 'package:shadi_flutter_master/model/testemonial_model.dart';
import 'package:shadi_flutter_master/view/dashboaard/dashboard.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/vendor_home_page/vendor_home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shadi_flutter_master/model/getVendorGalleryImagesByID.dart';
import 'package:shadi_flutter_master/model/get_review_by_vendorID.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/bottom_navigation_bar.dart';
import '../model/GetVendorLeads.dart';
import '../model/GetVendorReviewApi.dart';
import '../model/check_box_select.dart';
import '../model/city_data.dart';
import '../model/filter/FilterCityCategoryScreen.dart';
import '../model/filterdata_by_categoryID.dart';
import '../model/get_all_vendor_Data.dart';
import '../model/get_data_by_vendorID.dart';
import '../model/get_vendor_contactUS_byID.dart';
import '../model/get_vendor_extraServices_ByID.dart';
import '../model/get_vendor_vedios_by_ID.dart';
import '../model/latest_blog.dart';
import '../model/latest_trend_category.dart';
import '../model/our_amazing_work.dart';
import '../model/popular_search_vendors.dart';
import '../model/show_lead_according_lead_status.dart';
import '../model/state_data.dart';


import 'package:flutter/material.dart';


import '../model/stepper_plan_model.dart';
import '../model/vendor_category_api.dart';
import '../model/vendor_progressbar_indigator_model.dart';
import '../model/vendors_data_model.dart';
import '../view/dashboaard/E-envites/e-ivites.dart';
import '../view/dashboaard/EventsScreen/event_screen.dart';
import '../view/dashboaard/ShadiGenies/shadi_gines.dart';
enum RegistrationStatus { initial, success, failed }
  class VendorRegistrationProvider extends ChangeNotifier {
  String? vendorID;
  String? vendorNAME;
  String? vendorEMAIL;
  String? vendorPHONENO;


  XFile? _selectedImage;

  XFile? get selectedImage => _selectedImage;
  String? _webImageUrl;

  String? get webImageUrl => _webImageUrl;

  // Pick image from gallery or camera

  Future<void> pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);

    if (image != null) {
      _selectedImage = image;

      if (kIsWeb) {
        // For web, we can create a URL from the picked file
        _webImageUrl = await _createWebImageUrl(image);
      }

      notifyListeners();
    }
  }

  Future<String> _createWebImageUrl(XFile file) async {
    // Read the file as bytes
    final bytes = await file.readAsBytes();
    // Create a blob url from the bytes
    final url = Uri.dataFromBytes(bytes).toString();
    return url;
  }

  RegistrationStatus _registrationStatus = RegistrationStatus.initial;

  RegistrationStatus get registrationStatus => _registrationStatus;

  int _currentStep = 0;

  int get currentStep => _currentStep;

  void setStep(int step) {
    if (step >= 0 && step <= 3) {
      _currentStep = step;
      notifyListeners();
    }
  }

  void nextStep() {
    if (_currentStep < 3) {
      _currentStep++;
      notifyListeners();
    }
  }

  void previousStep() {
    if (_currentStep > 0) {
      _currentStep--;
      notifyListeners();
    }
  }


  ///--------------------------------API CALL HERE------------------------------------------------------///////
/////------------------------------------------------------------------------------///////////////////

  List<StateData> _states = [];
  List<CityData> _cities = [];
  bool _isLoading = false;
  String? _errorMessage;
  VendorCategoryApi? categoryData;
  String? selectedCategory;

  List<StateData> get states => _states;

  List<CityData> get cities => _cities;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  Future<void> fetchStateData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse("https://shaadipartners.com/api/state-api.php"),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        GetStateData stateApi = GetStateData.fromJson(jsonData);
        _states = stateApi.data ?? [];
      } else {
        _errorMessage = 'Failed to load states: ${response.reasonPhrase}';
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCityData(String state_id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse(
            "https://shaadipartners.com/api/get-city-api.php?state_id=$state_id"),
      );

      if (response.statusCode == 200) {
        // Clean the response by taking only the first valid JSON object
        String cleanResponse = response.body;
        if (cleanResponse.contains('}{')) {
          cleanResponse =
              cleanResponse.substring(0, cleanResponse.indexOf('}{') + 1);
        }

        final jsonData = json.decode(cleanResponse);
        if (jsonData['status'] == 'success' && jsonData['data'] != null) {
          final List<dynamic> cityList = jsonData['data'] as List;
          _cities = cityList.map((city) => CityData.fromJson(city)).toList();

          // Sort the cities by districtName in alphabetical order
          _cities.sort((a, b) => (a.districtName ?? "").compareTo(b.districtName ?? ""));

          print("Loaded ${_cities.length} cities");
          _cities.forEach((city) => print("City: ${city.districtName}"));
        } else {
          _errorMessage = 'No cities found';
        }
      } else {
        _errorMessage = 'Failed to load cities: ${response.reasonPhrase}';
      }
    } catch (e) {
      print("Error fetching cities: $e");
      _errorMessage = 'Error: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> showCategoryData() async {
    try {
      final response = await http.get(
        Uri.parse("https://shaadipartners.com/api/vender-category-api.php"),
      );

      if (response.statusCode == 200) {
        print("this the category i want to work" + response.body.toString());
        categoryData = VendorCategoryApi.fromJson(jsonDecode(response.body));

        notifyListeners();
      } else {
        throw Exception('Failed to load categories: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error fetching categories: $e');
    }
  }


  ///------------------------STEPPERS FOR VENDOR-----------------------------/////
  //------STEP-1----------------------------------------
  Future<void> vendorRegister({
    required String name,
    required String number,
    required String email,
    required String password,
    required String state,
    required String district,
    required String categoryId,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    _registrationStatus = RegistrationStatus.initial;
    notifyListeners();

    final Map<String, String> body = {
      'category_id': categoryId,
      'name': name,
      'state': state,
      'number': number,
      'email': email,
      'password': password,
      'district_name': district,
    };
    print("step: 1 $body");

    try {
      final response = await http.post(
        Uri.parse("https://shaadipartners.com/api/vendor-register-api.php"),
        body: body,
      );
      final prefs = await SharedPreferences.getInstance();

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = json.decode(response.body);
        if (responseData['status'] == 'success') {
          vendorID = responseData['id'].toString();
          await prefs.setString('vendor_id', vendorID!);
          _registrationStatus = RegistrationStatus.success;
          _errorMessage = null;
        } else {
          _registrationStatus = RegistrationStatus.failed;
          _errorMessage = responseData['message'] ?? 'Registration failed';
        }
      } else if (response.statusCode == 409) {
        _registrationStatus = RegistrationStatus.failed;
        _errorMessage = 'Email or mobile number already exists! Please try again.';
      } else {
        _registrationStatus = RegistrationStatus.failed;
        _errorMessage = 'Failed with status: ${response.statusCode}';
      }
    } catch (e) {
      _registrationStatus = RegistrationStatus.failed;
      _errorMessage = 'Network or server error: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //------STEP-2---------------------------------------------------

  bool _isLoadingStepTwo = false;
  String? _stepTwoError;

  bool get isLoadingStepTwo => _isLoadingStepTwo;

  String? get stepTwoError => _stepTwoError;
    Future<bool> registerVendorStepTwo({
      required String instagram,
      required String facebook,
      required String youtube,
      required String twitter,
      required String aboutYou,
    }) async {
      _isLoadingStepTwo = true;
      _stepTwoError = null;
      notifyListeners();

      const String url = 'https://shaadipartners.com/api/vender-register-step-2.php';

      try {
        if (_selectedImage == null) {
          _stepTwoError = 'Please select an image';
          return false;
        }

        final selectedInterests = checkboxValues.entries
            .where((entry) => entry.value)
            .map((entry) => entry.key)
            .toList();

        var request = http.MultipartRequest('POST', Uri.parse(url));

        request.fields['vendor_id'] = vendorID!;
        request.fields['instagram'] = instagram;
        request.fields['facebook'] = facebook;
        request.fields['youtube'] = youtube;
        request.fields['twitter'] = twitter;
        request.fields['about_you'] = aboutYou;

        for (int i = 0; i < selectedInterests.length; i++) {
          request.fields['interests[$i]'] = selectedInterests[i];
        }

        request.files.add(await http.MultipartFile.fromPath(
          'pic',
          _selectedImage!.path,
        ));

        // Print the request body before sending it
        print("Request Fields: ${request.fields}");
        print("Selected Interests: $selectedInterests");
        print("Image Path: ${_selectedImage!.path}");

        var response = await request.send();
        var responseData = await response.stream.bytesToString();
        var decodedResponse = json.decode(responseData);

        print("Response Data: $decodedResponse");

        if (response.statusCode == 200 || response.statusCode == 201) {
          if (decodedResponse['status'] == 'success') {
            print("Step Two Success: $decodedResponse");
            return true;
          } else {
            _stepTwoError = decodedResponse['message'] ?? 'Registration failed';
            return false;
          }
        } else {
          _stepTwoError = 'Failed to register vendor: ${response.statusCode}';
          return false;
        }
      } catch (e) {
        _stepTwoError = e.toString();
        return false;
      } finally {
        _isLoadingStepTwo = false;
        notifyListeners();
      }
    }


  //------STEP-3-----

  String? _error;

  String? get error => _error;

  Future<bool> vendorRegisterStepThree({
    required String vendorId,
    required String panNo,
    required String aadhaarNo,
    required String price,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final body = {
        'vendor_id': vendorID,
        'pan_no': panNo,
        'aadhaar_no': aadhaarNo,
        'price': price,
      };

      print("stepone33333333333333333333" + body.toString());
      var response = await http.post(
        Uri.parse('https://shaadipartners.com/api/vender-register-step-3.php'),
        body: body,
      );

      final responseData = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (responseData['status'] == 'success') {
          print("stepone33333333333333333333" + response.body.toString());
          print('Step 3 registration successful: ${response.body}');
          _isLoading = false;
          notifyListeners();
          return true;
        } else {
          _error = responseData['message'] ?? 'Registration failed';
          _isLoading = false;
          notifyListeners();
          return false;
        }
      } else {
        _error = 'Failed to submit form. Status: ${response.statusCode}';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'An error occurred: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  //------STEP-4-----



  //--------------Api to show all the vendors--------------------------
  VendorResponse? _vendorResponse;
  VendorResponse? get vendorResponse => _vendorResponse;
  Future<void> getAllVendorsData(String cityName) async {
    _isLoading = true;
    _errorMessage = null;
    _vendorResponse = null; // Reset previous response
    notifyListeners();
var url = 'https://shaadipartners.com/api/get-vendor-by-city&category.php?&district_name=$cityName';
print("urttt::::::::::::"+url);
    try {
      final response = await http.get(
        Uri.parse(url,
            // "https://shaadipartners.com/api/get-vendor-by-city&category.php?&district_name=$cityName"
        ),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        // Add a print statement to debug the response
        print("Vendors Response: $jsonData");

        _vendorResponse = VendorResponse.fromJson(jsonData);

        // Verify data is populated
        print("Number of vendors: ${_vendorResponse!.data!.length}");
      } else if (response.statusCode == 404) {
        // Handle 404 error with specific message
        _errorMessage = 'No vendors found in this city.';
        print(_errorMessage);
      } else {
        _errorMessage = 'Failed to load vendors: ${response.reasonPhrase}';
        print(_errorMessage);
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
      print(_errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }




  FilterDataCategoryId? _filterDataCategoryId;
  FilterDataCategoryId? get filterDataCategoryId  => _filterDataCategoryId;
  Future getAllVendorsCategoryByID(String categoryID) async {
    _isLoading = true;
    notifyListeners();

    var url = 'https://shaadipartners.com/api/get-vendor-by-city&category.php?&category_id=$categoryID';
    print("url::::::::::::::::::" + url);

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        _filterDataCategoryId = FilterDataCategoryId.fromJson(jsonData);
        _isLoading = false;
        notifyListeners();
      } else {
        _isLoading = false;
        print('Failed to load data: ${response.statusCode}');
        notifyListeners();
      }
    } catch (e) {
      _isLoading = false;
      print('Error fetching data: $e');
      notifyListeners();
    }
  }




  LatestTrendCategory? _apiResponse;

  LatestTrendCategory? get apiResponse => _apiResponse;

  Future<void> fetchTrends() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final url = Uri.parse(
          'https://shaadipartners.com/api/latest-cateogry.php');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        print('response of the :::::::::::::::' + response.body.toString());
        final data = json.decode(response.body);
        _apiResponse = LatestTrendCategory.fromJson(data);
      } else {
        throw HttpException('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      _error = e.toString();
      _apiResponse = null;
      debugPrint('Error fetching trends: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  List<SearchItem> _searchItems = [];

  List<SearchItem> get searchItems => _searchItems;

  Future<void> fetchTrendsByCity() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final url = Uri.parse(
          'https://shaadipartners.com/api/get-popular-search-city.php');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        if (jsonData['data'] != null) {
          _searchItems = (jsonData['data'] as List)
              .map((item) => SearchItem.fromJson(item))
              .toList();
        }
        _error = null;
      } else {
        _error = 'Failed to load data: ${response.statusCode}';
        _searchItems = [];
      }
    } catch (e) {
      _error = 'Error occurred: $e';
      _searchItems = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  OurAmazingWork? amazingWork;

  VendorRegistrationProvider() {
    fetchOurAmazingWork();
  }

  Future<void> fetchOurAmazingWork() async {
    try {
      final response = await http.get(
        Uri.parse('https://shaadipartners.com/api/get-our-amazing-work.php'),
      );

      if (response.statusCode == 200) {
        print("amazing work ::::::::::::::::" + response.body.toString());
        final jsonData = json.decode(response.body);
        amazingWork = OurAmazingWork.fromJson(jsonData);
        notifyListeners();
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      print('Error fetching data: $e');
    }
  }


  List<BlogData> _blogs = [];


  List<BlogData> get blogs => _blogs;

  Future<void> getLatestBlog() async {
    try {
      _isLoading = true;
      notifyListeners();

      final response = await http.get(
        Uri.parse('https://shaadipartners.com/api/get-letest-blog.php'),
      );

      if (response.statusCode == 200) {
        print("API Response: ${response.body}");
        final jsonResponse = json.decode(response.body);
        final blogModel = BlogModel.fromJson(jsonResponse);
        _blogs = blogModel.data;
      } else {
        print("Error: Failed to fetch blogs, Status Code: ${response
            .statusCode}");
      }
    } catch (e) {
      print("Exception occurred: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  dynamic _vendorData;


  dynamic get vendorData => _vendorData;


  FilterDataCategoryId? _filtercategoryData;
  FilterDataCategoryId? get filtercategoryData => _filtercategoryData;
  bool _isInitialized = false;
  Future<void> getDatabyCategory(String categoryID, String? cityname) async {
    var url = "https://shaadipartners.com/api/get-vendor-by-city&category.php?category_id=$categoryID&district_name=$cityname";
    print("Fetching from URL: $url");

    try {
      // Step 1: Set loading and clear old data
      _filtercategoryData = null;
      _isLoading = true;
      notifyListeners();

      // Step 2: Make the HTTP request
      final response = await http.get(Uri.parse(url));

      // Step 3: Handle the response
      if (response.statusCode == 200) {
        print("Response Body: ${response.body}");
        final jsonData = jsonDecode(response.body);
        _filtercategoryData = FilterDataCategoryId.fromJson(jsonData);
      } else {
        print("Error: Failed to fetch vendors, Status Code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching vendors: $e");
    } finally {
      // Step 4: Reset loading and update UI
      _isLoading = false;
      notifyListeners();
    }
  }



  ///-----------------------SECTION-----------------------------------------

  void _clearData() {
    _reviewByVendorID = null;
    _getVendorGalleryImagesByID = null;
    _getVendorContactUsByID = null;
    _getVendorVideoByID = null;
    _getVendorExtraServicesByID = null;
    notifyListeners(); // Notify listeners to update the UI
  }

  // Method to fetch all data for a new vendor ID
  Future<void> fetchDataForVendor(String vendor_ID) async {

    _clearData(); // Clear previous data
    await getReviewByVendorId(vendor_ID);
    await getVendorGalleryImagesByVendorId(vendor_ID);
    await getVendorContactUsByVendorId(vendor_ID);
    await getVendorVideosByVendorId(vendor_ID);
    await getVendorVendorsExtraServicesByVendorId(vendor_ID);
  }

  Future<void> loadVendorDetails() async {
    final prefs = await SharedPreferences.getInstance();
    vendorID = prefs.getString('vendorID');
    vendorNAME = prefs.getString('vendorNAME');
    vendorEMAIL = prefs.getString('vendorEMAIL');
    vendorPHONENO = prefs.getString('vendorPHONENO');
    print("Vendor details loaded successfully!");
    print(vendorID);
    print(vendorNAME);
    print(vendorEMAIL);
    print(vendorPHONENO);
    notifyListeners();
  }


  GetDataByVendorID? _getDataByVendorID;
  GetDataByVendorID? get getDataByVendorID  => _getDataByVendorID;
    Future<void> getDetailByVendorId(String vendor_ID) async {
      print("API hit:::::::::");
      final url = "https://shaadipartners.com/api/get-vendor-detail.php?vendor_id=$vendor_ID";
      print(url);

      try {
        _isLoading = true;
        _getDataByVendorID = null;
        notifyListeners();

        final response = await http.get(Uri.parse(url));

        if (response.statusCode == 200) {
          final jsonData = json.decode(response.body);

          if (jsonData['status'] == 'success' && jsonData['data'] != null) {
            if (jsonData is Map<String, dynamic>) {
              _getDataByVendorID = GetDataByVendorID.fromJson(jsonData);
            }

            final prefs = await SharedPreferences.getInstance();
            await prefs.setString('vendorID', vendor_ID);
            await prefs.setString('vendorNAME', _getDataByVendorID?.data?.name ?? '');
            await prefs.setString('vendorEMAIL', _getDataByVendorID?.data?.email ?? '');
            await prefs.setString('vendorPHONENO', _getDataByVendorID?.data?.number ?? '');

            print("Saved Email: ${_getDataByVendorID?.data?.email}");
          } else {
            print("Error: ${jsonData['message'] ?? 'Unknown error'}");
          }
        }
        else {
          print("HTTP Error: ${response.statusCode}");
        }
      } catch (e) {
        print("Error fetching vendor details: $e");
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    }


    Future<void> clearVendorData() async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('vendorID');
      await prefs.remove('vendorNAME');
      await prefs.remove('vendorEMAIL');
      await prefs.remove('vendorPHONENO');
      print("Vendor data cleared.");
    }
  GetReviewByVendorID? _reviewByVendorID;
  GetReviewByVendorID? get reviewByVendorID => _reviewByVendorID;
  Future<void> getReviewByVendorId(String vendor_ID) async {
    final prefs = await SharedPreferences.getInstance();
    String? vendorID = prefs.getString('vendor_id');
    if (vendorID == null) return;

    final String url = 'https://shaadipartners.com/api/get-review-vendor.php?vendor_id=$vendor_ID';
    print("getReviewByVendorId-url"+url);
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        _reviewByVendorID = GetReviewByVendorID.fromJson(json.decode(response.body));
        notifyListeners();
      } else {
        print("Error: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    }
  }


  GetVendorGalleryImagesByID? _getVendorGalleryImagesByID;
  GetVendorGalleryImagesByID? get getVendorGalleryImagesByID => _getVendorGalleryImagesByID;

  Future<void> getVendorGalleryImagesByVendorId(String vendor_ID ) async {
    final prefs = await SharedPreferences.getInstance();
    String? vendorID = prefs.getString('vendor_id');
    if (vendorID == null) return;
var url = 'https://shaadipartners.com/api/get-vendor-gallery-img.php?vendor_id=$vendor_ID';
print("getVendorGalleryImagesByVendorId::::"+url);
    final response = await http.get(
      Uri.parse(url),
    );
    if (response.statusCode == 200) {
      _getVendorGalleryImagesByID = GetVendorGalleryImagesByID.fromJson(json.decode(response.body));
      notifyListeners();
    } else {
      print(response.body);
    }
  }

  GetVendorContactUsByID? _getVendorContactUsByID;
  GetVendorContactUsByID? get getVendorContactUsByID => _getVendorContactUsByID;

  Future<void> getVendorContactUsByVendorId(String vendor_ID) async {
    final prefs = await SharedPreferences.getInstance();
    String? vendorID = prefs.getString('vendor_id');
    if (vendorID == null) return;

    final response = await http.get(
      Uri.parse('https://shaadipartners.com/api/get-vendor-contact-us-detail.php?vendor_id=$vendor_ID'),
    );

    if (response.statusCode == 200) {
      _getVendorContactUsByID = GetVendorContactUsByID.fromJson(json.decode(response.body));
      notifyListeners();
    } else {
      print(response.body);
    }
  }

  GetVendorVideoByID? _getVendorVideoByID;
  GetVendorVideoByID? get getVendorVideoByID => _getVendorVideoByID;

  Future<void> getVendorVideosByVendorId(String new_vendorID) async {
    final prefs = await SharedPreferences.getInstance();
    String? vendorID = prefs.getString('vendor_id');
    if (vendorID == null) return;
var url = 'https://shaadipartners.com/api/get-vendor-videos.php?vendor_id=$new_vendorID';
print("getVendorVideosByVendorId$new_vendorID"+url);
    final response = await http.get(
      Uri.parse(url),
    );
    if (response.statusCode == 200) {
      _getVendorVideoByID = GetVendorVideoByID.fromJson(json.decode(response.body));
      notifyListeners();
    } else {
      print(response.body);
    }
  }

  GetVendorExtraServicesByID? _getVendorExtraServicesByID;
  GetVendorExtraServicesByID? get getVendorExtraServicesByID => _getVendorExtraServicesByID;

  Future<void> getVendorVendorsExtraServicesByVendorId(String new_vendorID) async {
    final prefs = await SharedPreferences.getInstance();
    String? vendorID = prefs.getString('vendor_id');
    if (vendorID == null) return;
var url = 'https://shaadipartners.com/api/get-vendor-extra-services.php?vendor_id=$new_vendorID';
print(url+"getVendorVendorsExtraServicesByVendorId:::::::::::::::::::");
    final response = await http.get(
      Uri.parse(url),
    );

    if (response.statusCode == 200) {
      _getVendorExtraServicesByID = GetVendorExtraServicesByID.fromJson(json.decode(response.body));
      notifyListeners();
    } else {
      print(response.body);
    }
  }


  ///-----------------------SECTION---------------------------------------------------

    Future<void> submitTheReviewOfVendor(
        BuildContext context,
        String name,
        String number,
        String email,
        String message,
        String rating,
        String date) async {
      final prefs = await SharedPreferences.getInstance();
      var vendorId = prefs.getString('vendorID') ?? "";
      var vendorName = prefs.getString('vendorNAME') ?? "";
      var vendorEmail = prefs.getString('vendorEMAIL') ?? "";
      var vendorPhoneNo = prefs.getString('vendorPHONENO') ?? "";

      // Validate Mobile Number (Should be exactly 10 digits)
      if (vendorPhoneNo.length != 10) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Mobile number must be exactly 10 digits."),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      var body = {
        "vender_id": vendorId,
        "name": name,
        "email": email,
        "mobile_no": number,
        "message": message,
        "rating": rating,
        "event_date": date,
      };

      print(body);

      try {
        var response = await http.post(
          Uri.parse('https://shaadipartners.com/api/customer-post-review.php'),
          body: body,
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          print(response.body);
          CoolAlert.show(
            context: context,
            type: CoolAlertType.success,
            title: "Success",
            text: "Review submitted successfully!",
            confirmBtnText: "Done",
            backgroundColor: Colors.green.shade100,
            onConfirmBtnTap: () {
              Get.back();
            },
          );

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Review submitted successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          var responseData = json.decode(response.body);

          if (responseData["status"] == "error" &&
              responseData["message"] == "Validation failed" &&
              responseData["errors"] != null &&
              responseData["errors"]
                  .contains("A review with the same vendor and either the email or phone number already exists.")) {
            // Show the CoolAlert for duplicate review error
            CoolAlert.show(
              context: context,
              type: CoolAlertType.info,
              title: "Already Reviewed",
              text:
              "You have already reviewed this vendor\nThanks for the review!",
              confirmBtnText: "Done",
            );
          } else {
            // Generic error message
            print(response.body);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Failed to submit review. Try again later."),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      } catch (e) {
        print("Exception: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("An error occurred. Please try again later."),
            backgroundColor: Colors.red,
          ),
        );
      }
    }



  Future<void> geniesSubmit({
    required BuildContext context,
    required String name,
    required String email,
    required String address,
    required String serviceDate,
    required String budget,
    required String details,
    required String service,
    required String number,
  }) async {
    final body = {
      "name": name,
      "email": email,
      "address": address,
      "service_date": serviceDate,
      "budget": budget,
      "details": details,
      "service": service,
      "number": number,
    };

    print(body);
    try {
      final response = await http.post(
        Uri.parse("https://shaadipartners.com/api/add-gennie.php"),
        body: body,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.body.toString());
        final responseBody = jsonDecode(response.body);
        if (responseBody['success'] == true) {
          // Handle success response
          print("Form submitted successfully");
          // Show success snackbar
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Form submitted successfully'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
          Get.to(ShadiDashBoard());


        } else {
          print(response.body.toString());
          // Handle API error
          print("API error: ${responseBody['message']}");
        }
      } else {
        print(response.body.toString());
        // Handle server error
        print("Server error: ${response.statusCode}");
      }
    } catch (e) {
      // Handle network error
      print("Network error: $e");
    }
  }


  ///------------------API FOR LOGIN VENDOR DASHBOARD--------------------

    Future<bool> vendorLogin({required String email, required String password}) async {
      _isLoading = true;
      notifyListeners();

      try {
        var body = {
          "email": email,
          "password": password,
        };

        var response = await http.post(
          Uri.parse('https://shaadipartners.com/api/vendor-login-api.php'),
          body: body,
        );

        _isLoading = false;
        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');

        if (response.statusCode == 200 || response.statusCode == 201) {
          var responseData = json.decode(response.body);

          if (responseData['status'] == 'success') {
            var vendorID = responseData['vendor_id'];
            final SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setString('vendor_id', vendorID);
            await prefs.setBool('is_logged_in', true); // Store login state

            print('Vendor ID: $vendorID');

            Get.offAll(() => VendorBottomNavigationBar()); // Navigate to dashboard
            return true;
          } else {
            print('Login failed: ${responseData['message']}');
            return false;
          }
        } else {
          print('Server error: ${response.statusCode}');
          return false;
        }
      } catch (e) {
        _isLoading = false;
        print('Error occurred: $e');
        return false;
      } finally {
        notifyListeners();
      }
    }

  Future<void> fetchVendorDetails() async {
    final prefs = await SharedPreferences.getInstance();
    vendorID = prefs.getString('vendorID');
    vendorNAME = prefs.getString('vendorNAME');
    vendorEMAIL = prefs.getString('vendorEMAIL');
    vendorPHONENO = prefs.getString('vendorPHONENO');
    notifyListeners();
  }

    // Future<bool> uploadGalleryImages({
    //   required BuildContext context,
    //   required String vendorName,
    //   required String email,
    //   required String phone,
    //   required File imageFile,
    // }) async {
    //   _isLoading = true;
    //   notifyListeners();
    //   final prefs = await SharedPreferences.getInstance();
    //   String? vendorID = prefs.getString('vendor_id');
    //   if (vendorID == null) return false;
    //
    //   try {
    //     var uri = Uri.parse('https://shaadipartners.com/api/update-gallery.php');
    //     var request = http.MultipartRequest('POST', uri);
    //
    //     request.fields['vendor_id'] = vendorID;
    //     request.fields['vendor_name'] = vendorName;
    //     request.fields['email'] = email;
    //     request.fields['phone'] = phone;
    //
    //     var fileStream = http.MultipartFile.fromBytes(
    //       'pic',
    //       await imageFile.readAsBytes(),
    //       filename: imageFile.path.split('/').last,
    //     );
    //     request.files.add(fileStream);
    //
    //     // ✅ Print request fields before sending
    //     print("Request Fields: ${request.fields}");
    //     print("Uploading file: ${imageFile.path}");
    //
    //     var response = await request.send();
    //     _isLoading = false;
    //
    //     if (response.statusCode == 200 || response.statusCode == 201) {
    //       var responseBody = await response.stream.bytesToString();
    //       var responseData = jsonDecode(responseBody);
    //
    //       // ✅ Print response from the API
    //       print("Response Data: $responseData");
    //
    //       if (responseData['status'] == 'success') {
    //         print('Upload Success: $responseData');
    //         getVendorGalleryImagesByVendorId(vendorID);
    //         CoolAlert.show(
    //             context: context,
    //             type: CoolAlertType.success,
    //             title: "Success",
    //             text: "Images Uploaded successfully!",
    //             confirmBtnText: "Done",
    //             backgroundColor: Colors.green.shade100,
    //             loopAnimation: true,
    //             onConfirmBtnTap: (){
    //               Navigator.pushReplacement(
    //                 context,
    //                 MaterialPageRoute(builder: (context) => VendorBottomNavigationBar()),
    //               );
    //             }
    //         );
    //         return true;
    //
    //       } else {
    //         print('Upload Failed: $responseData');
    //         throw Exception(responseData['message'] ?? 'API call failed');
    //       }
    //     } else {
    //       throw Exception('Failed to upload image: ${response.statusCode}');
    //     }
    //   } catch (error) {
    //     _isLoading = false;
    //     print('Image Upload Error: $error');
    //     return false;
    //   } finally {
    //     _isLoading = false;
    //     notifyListeners();
    //   }
    // }

    Future<bool> uploadGalleryImages({
      required BuildContext context,
      required String vendorName,
      required String email,
      required String phone,
      required File imageFile,
    }) async {
      _isLoading = true;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      String? vendorID = prefs.getString('vendor_id');
      if (vendorID == null) return false;

      try {
        // Get file size in bytes
        int fileSizeInBytes = await imageFile.length();
        double fileSizeInMB = fileSizeInBytes / (1024 * 1024); // Convert to MB

        // Check if file size is too large
        if (fileSizeInMB > 1) { // Limit: 1MB
          _isLoading = false;
          notifyListeners();

          CoolAlert.show(
            context: context,
            type: CoolAlertType.error,
            title: "Error",
            text: "Image size too big! Please upload an image smaller than 1MB.",
            confirmBtnText: "OK",
            backgroundColor: Colors.red.shade100,
            loopAnimation: true,
          );

          return false;
        }

        var uri = Uri.parse('https://shaadipartners.com/api/update-gallery.php');
        var request = http.MultipartRequest('POST', uri);

        request.fields['vendor_id'] = vendorID;
        request.fields['vendor_name'] = vendorName;
        request.fields['email'] = email;
        request.fields['phone'] = phone;

        var fileStream = http.MultipartFile.fromBytes(
          'pic',
          await imageFile.readAsBytes(),
          filename: imageFile.path.split('/').last,
        );
        request.files.add(fileStream);

        print("Request Fields: ${request.fields}");
        print("Uploading file: ${imageFile.path}");

        var response = await request.send();
        _isLoading = false;

        if (response.statusCode == 200 || response.statusCode == 201) {
          var responseBody = await response.stream.bytesToString();
          var responseData = jsonDecode(responseBody);

          print("Response Data: $responseData");

          if (responseData['status'] == 'success') {
            print('Upload Success: $responseData');
            getVendorGalleryImagesByVendorId(vendorID);

            CoolAlert.show(
              context: context,
              type: CoolAlertType.success,
              title: "Success",
              text: "Image uploaded successfully!",
              confirmBtnText: "Done",
              backgroundColor: Colors.green.shade100,
              loopAnimation: true,
              onConfirmBtnTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => VendorBottomNavigationBar()),
                );
              },
            );
            return true;
          } else {
            print('Upload Failed: $responseData');
            throw Exception(responseData['message'] ?? 'API call failed');
          }
        } else {
          throw Exception('Failed to upload image: ${response.statusCode}');
        }
      } catch (error) {
        _isLoading = false;
        print('Image Upload Error: $error');
        return false;
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    }




    Future<void> handleVendorImageUpload(BuildContext context, String vendorId, File imageFile) async {
    // Fetch vendor details by vendor ID
    await getDetailByVendorId(vendorId);

    // Upload image after fetching details
    await uploadVendorImage(context, imageFile);
  }
  Future<void> uploadVendorImage(BuildContext context, File imageFile) async {

    // final prefs = await SharedPreferences.getInstance();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? newsavedvendorId = prefs.getString('vendor_id');
    var vendor_id = prefs.get('vendor_id');
    var vendor_name = prefs.get('vendorNAME');
    var vendor_email = prefs.get('vendorEMAIL');
    var vendor_phoneNO = prefs.get('vendorPHONENO');
    try {
      bool isUploaded = await uploadGalleryImages(
        // vendorId: newsavedvendorId.toString(),
        context: context,
        vendorName: vendor_name.toString(),
        email: vendor_email.toString(),
        phone: vendor_phoneNO.toString(),
        imageFile: imageFile,
      );

      if (isUploaded) {
        print("Image uploaded successfully!");
      } else {
        print("Image upload failed.");
      }
    } catch (e) {
      print("Error during image upload: $e");
    }
  }


  Future<void> uploadYouTubeVedios(BuildContext context, String vedioLink) async {
    final prefs = await SharedPreferences.getInstance();
    String? vendorID = prefs.getString('vendor_id');
    if (vendorID == null) return;

    var body = {
      "vendor_id": vendorID,
      "vendor_name": prefs.getString('vendorNAME') ?? '',
      "email": prefs.getString('vendorEMAIL') ?? '',
      "video_link": vedioLink,
      "phone": prefs.getString('vendorPHONENO') ?? '',
    };

    try {
      var response = await http.post(
        Uri.parse('https://shaadipartners.com/api/update-youtube-video.php'),
        body: body,
      );
      print(body);
      // Add this check
      if (!context.mounted) return;

      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.body.toString());
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Video Uploaded successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        CoolAlert.show(
          context: context,
          type: CoolAlertType.success,
          title: "Success",
          text: "Video Uploaded successfully!",
          confirmBtnText: "Done",
          backgroundColor: Colors.green.shade100,
          loopAnimation: true,
          onConfirmBtnTap: (){
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => VendorBottomNavigationBar()),
            );
          }
        );
        print(response.body.toString());
       Get.to(VendorBottomNavigationBar());
      } else {
        print(response.body.toString());
        // Add error SnackBar for better user feedback
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${response.reasonPhrase}'),
            backgroundColor: Colors.red,
          ),
        );
        print("Error: ${response.statusCode}");
        print("Response: ${response.body}");
      }
    } catch (e) {
      // Add this check for catch block too
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Network error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
      print("Exception occurred: $e");
    }
  }
  Future<void> updateExtraServices(BuildContext context, String extraServices) async {
    final prefs = await SharedPreferences.getInstance();
    String? vendorID = prefs.getString('vendor_id');
    if (vendorID == null) return;

    var body = {
      "vendor_id": vendorID,
      "vendor_name": prefs.getString('vendorNAME') ?? '',
      "email": prefs.getString('vendorEMAIL') ?? '',
      "extra_service": extraServices,
      "phone": prefs.getString('vendorPHONENO') ?? '',
    };

    try {
      var response = await http.post(
        Uri.parse('https://shaadipartners.com/api/update-extra-services.php'),
        body: body,
      );

      if (!context.mounted) return; // Check if context is still valid

      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.body.toString());
        CoolAlert.show(
            context: context,
            type: CoolAlertType.success,
            title: "Success",
            text: "Extra Services Uploaded successfully!",
            confirmBtnText: "Done",
            backgroundColor: Colors.green.shade100,
            loopAnimation: true,
            onConfirmBtnTap: (){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => VendorBottomNavigationBar()),
              );
            }
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${response.reasonPhrase}'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Network error occurred.'),
            backgroundColor: Colors.red,
          ),
        );
      }
      print('Error: $e');
    }
  }



    GetVendorLeads? _getVendorLeads;
    GetVendorLeads? get getVendorLeads => _getVendorLeads;
    int get totalLeads => _getVendorLeads?.data?.isNotEmpty == true ? _getVendorLeads!.data!.length : 0;

    Future<void> fetchVendorLeads() async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? vendorId = prefs.getString('vendor_id');

      var url = 'https://shaadipartners.com/api/show-leads.php?vendor_id=$vendorId';

      try {
        final response = await http.get(Uri.parse(url));

        if (response.statusCode == 200) {
          var data = json.decode(response.body);
          _getVendorLeads = GetVendorLeads.fromJson(data);
          notifyListeners();
        } else {
          throw Exception('Failed to load data');
        }
      } catch (error) {
        _getVendorLeads = GetVendorLeads(data: []); // Set empty data to avoid null errors
        notifyListeners();
        print('Error fetching vendor leads: $error');
      }
    }

    GetVendorReviewApi? _getVendorReviewApi;
    GetVendorReviewApi? get getVendorReview => _getVendorReviewApi;
    int get totalReviews => _getVendorReviewApi?.data?.isNotEmpty == true ? _getVendorReviewApi!.data!.length : 0;
    String noReviewMessage = "No reviews yet";
    Future<void> fetchVendorReviews() async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? vendorId = prefs.getString('vendor_id');

      try {
        final response = await http.get(Uri.parse('https://shaadipartners.com/api/get-review-vendor.php?vendor_id=$vendorId'));

        if (response.statusCode == 200) {
          var data = json.decode(response.body);
          _getVendorReviewApi = GetVendorReviewApi.fromJson(data);
        } else if (response.statusCode == 404) {
          _getVendorReviewApi = GetVendorReviewApi(data: []);
          noReviewMessage = "No review you get"; // Set message when no reviews are found
        } else {
          throw Exception('Failed to load data');
        }
      } catch (error) {
        _getVendorReviewApi = GetVendorReviewApi(data: []);
        noReviewMessage = "Error fetching reviews"; // Handle general errors
      }
      notifyListeners();
    }



    FilterCityCategoryScreen? _filterCityCategoryScreen;
  FilterCityCategoryScreen? get filterCityCategoryScreen => _filterCityCategoryScreen;
  List<DataFilterCityCategory>? filteredData;
  Future<void> filterCityAndCategory(BuildContext context, String city, String categoryID) async {
    try {
      var response = await http.get(Uri.parse('https://shaadipartners.com/api/get-vendor-by-city&category.php?category_id=$categoryID&district_name=$city'));

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        _filterCityCategoryScreen = FilterCityCategoryScreen.fromJson(jsonResponse);
        filteredData = _filterCityCategoryScreen?.data;
        _errorMessage = null;
      } else if (response.statusCode == 404) {
        filteredData = [];
        _errorMessage = 'No vendors found in this category and location';
      } else {
        _errorMessage = 'An error occurred: ${response.statusCode}';
        filteredData = null;
      }

      notifyListeners();
    } catch (e) {
      _errorMessage = 'Network error: ${e.toString()}';
      filteredData = null;
      notifyListeners();
    }
  }

    Future<void> enquireForm({
      required BuildContext context,
      required String vendor_ID,
      required String name,
      required String email,
      required String mobileNo,
      required String details,
      required String budget,
      required String service,
    }) async {
      final prefs = await SharedPreferences.getInstance();
      var vendor_id = prefs.get('vendorID');

      var body = {
        "vendor_id": vendor_ID,
        "name": name.toString(),
        "email": email.toString(),
        "mobile_no": mobileNo.toString(),
        "Details": details.toString(),
        "Budget": budget.toString(),
        "service": service.toString(),
      };

      print(body);

      try {
        var response = await http.post(
          Uri.parse("https://shaadipartners.com/api/customer-register.php"),
          body: body,
        );

        if (response.statusCode == 200 || response.statusCode == 201) {

          await CoolAlert.show(
            context: context,
            type: CoolAlertType.success,
            title: "Success",
            text: "Enquiry submitted successfully!",
            confirmBtnText: "Done",
            backgroundColor: Colors.green.shade100,
            loopAnimation: true,
          );

          print("Response: ${response.body}");
        } else {
          print("Error: ${response.body}");
          // Show error dialog
          await showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Error'),
                content: const Text('An error occurred. Please try again later.'),
                actions: [
                  TextButton(
                    child: const Text('OK'),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              );
            },
          );
        }
      } catch (e) {
        print("Exception: $e");
        // Show exception dialog
        await showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Error'),
              content: const Text('An error occurred. Please try again later.'),
              actions: [
                TextButton(
                  child: const Text('OK'),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            );
          },
        );
      }
    }



  GetAllVendors? _getAllVendors;
  GetAllVendors? get getAllVendors => _getAllVendors;

  Future<void> getVendorsAll() async {
    var response = await http.get(Uri.parse(
        'https://shaadipartners.com/api/get-vendor-by-city&category.php'));
    if (response.statusCode == 200) {
      print(response.body.toString());
      _getAllVendors = GetAllVendors.fromJson(json.decode(response.body));
      notifyListeners();
    } else {
      print(response.body.toString());
    }
  }




  Map<String, bool> checkboxValues = {};
  CheckBoxSelect? _checkBoxSelect;
  CheckBoxSelect? get checkBoxSelect => _checkBoxSelect;
  Future<void> fetchSubCategories(String categoryId) async {
    print("fetchSubCategories(String categoryId):::::::::::::::::::::::");
    print("fetchSubCategories(String categoryId):::::::::::::::::::::::");

    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      final response = await http.get(Uri.parse('https://shaadipartners.com/api/get-service.php?category_id=$categoryId'));

      if (response.statusCode == 200) {
        print("::::::fetchSubCategori:::::::::::::::::::"+response.body.toString());
        final responseData = json.decode(response.body);
        CheckBoxSelect checkBoxSelect = CheckBoxSelect.fromJson(responseData);

        if (checkBoxSelect.status == 'success') {
          print(response.body.toString());
          List<CheckBoxSelectData> subcategories = checkBoxSelect.data ?? [];
          // Initialize checkbox values
          checkboxValues = {
            for (var subcategory in subcategories) subcategory.subcatName ?? '': false,
          };
        } else {
          _errorMessage = checkBoxSelect.message ?? 'Unknown error occurred';
        }
      } else {
        _errorMessage = 'Failed to load data. Status code: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'An error occurred: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateCheckboxValue(String key, bool value) {
    checkboxValues[key] = value;
    notifyListeners();
  }


  Future<String?> getVendorID() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('vendorID');
  }

Future<void> selectYourPlan(BuildContext context, String planid )async{
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  String? vendorId = prefs.getString('vendor_id');
    var body = {
     "vendor_id": vendorId,
     "plan_id": planid.toString(),
    };
    print("plan"+body.toString());
    var response =await  http.post(Uri.parse('https://shaadipartners.com/api/vender-register-step-4.php'),
    body: body,
    );
    if(response.statusCode == 201 || response.statusCode == 200){
      getVendorID();
      print(response.body.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Plan Upgraded successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      Get.to((VendorBottomNavigationBar()));
    }else{
      print(response.body.toString());
    }
}


  // int? selectedStatus;
  //
  // Future<void> changeLeadStatus(BuildContext context, int leadId, int leadStatus) async {
  //   String url = 'https://shaadipartners.com/api/change-vendor-lead-status.php';
  //
  //   var body = {
  //     'lead_id': leadId.toString(),
  //     'lead_status': leadStatus.toString(),
  //   };
  //
  //   var response = await http.post(Uri.parse(url), body: body);
  //   print(body);
  //
  //   if (response.statusCode == 200) {
  //     print(response.body);
  //     selectedStatus = leadStatus;
  //     notifyListeners();
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('Enquiry submitted successfully!'),
  //         backgroundColor: Colors.green,
  //       ),
  //     );
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('Some Error!'),
  //         backgroundColor: Colors.redAccent,
  //       ),
  //     );
  //     print(response.body);
  //   }
  // }
  //


Future<void> searchVendorByName(String inputTextField)async{
    
    var response = await http.get(Uri.parse("https://shaadipartners.com/api/get-vendor-by-city&category.php?vendor_name=$inputTextField")
    );
    if(response.statusCode == 200){
      print(response.body.toString());
    }else{
      print(response.body.toString());
    }
}






  TestimonialModel? _testimonialModel;
  TestimonialModel? get testimonial => _testimonialModel;

  Future<void> fetchTestimonial() async {
    final response = await http.get(
      Uri.parse('https://shaadipartners.com/api/get-testomoinal.php'),
    );

    if (response.statusCode == 200) {
      print(response.body);
      _testimonialModel = TestimonialModel.fromJson(json.decode(response.body));
      notifyListeners();
    } else {
      throw Exception('Failed to load testimonials');
    }
  }



  GetVendorShowleadaccordingleadstatus? _vendorLeads;
  GetVendorShowleadaccordingleadstatus? get getVendorLeadsaccordingleadstatusApi => _vendorLeads;
  int? selectedStatus;
  Future<void> getVendorShowleadaccordingleadstatusApi(String status_number) async {
    final prefs = await SharedPreferences.getInstance();
    String? vendor_ID = prefs.getString('vendor_id');
    var url = 'https://shaadipartners.com/api/show-leads.php?vendor_id=$vendor_ID&status=$status_number';
    final response = await http.get(
      Uri.parse(url),
    );

    if (response.statusCode == 200) {
      print("GetVendorShowleadaccordingleadstatus"+response.body);
      _vendorLeads = GetVendorShowleadaccordingleadstatus.fromJson(json.decode(response.body));
      notifyListeners();
    } else {
      print( "GetVendorShowleadaccordingleadstatus"+response.body);
      throw Exception('Failed to load leads');
    }
  }
  List<GetVendorShowleadaccordingleadstatusData>? getLeadsByStatus(int status) {
    if (_vendorLeads == null || _vendorLeads!.data == null) {
      return null;
    }
    return _vendorLeads!.data!
        .where((lead) => lead.vendorCurrentStatus == status.toString())
        .toList();
  }
  Future<void> changeLeadStatus(BuildContext context, int leadId, int leadStatus) async {
    String url = 'https://shaadipartners.com/api/change-vendor-lead-status.php';

    var body = {
      'lead_id': leadId.toString(),
      'lead_status': leadStatus.toString(),
    };

    var response = await http.post(Uri.parse(url), body: body);
    print(body);

    if (response.statusCode == 200) {
      print(response.body);
      selectedStatus = leadStatus;
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enquiry submitted successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      // Refresh leads after status change
      await getVendorShowleadaccordingleadstatusApi(selectedStatus.toString());
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Some Error!'),
          backgroundColor: Colors.redAccent,
        ),
      );
      print(response.body);
    }
  }


  String message = '';

    Future<void> updateVendorProfile(BuildContext context, Map<String, String> formData) async {
      _isLoading = true;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      String? vendorID = prefs.getString('vendor_id');

      if (vendorID != null && vendorID.isNotEmpty) {
        formData['vendor_id'] = vendorID;
      }

      print('🔹 Sending API Request to Server...');
      print('🔹 Request Body: $formData');

      const String url = 'https://shaadipartners.com/api/vendor-profile-update.php';

      try {
        final response = await http.post(
          Uri.parse(url),
          body: formData,
        );

        final data = json.decode(response.body);
        print('🔹 API Response: $data'); // Print entire response

        if (data['status'] == 'success') {
          message = data['message'];
          Get.to(VendorBottomNavigationBar());
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Profile Updated Successfully'),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Plan Upgraded successfully!'),
              backgroundColor: Colors.redAccent,
            ),
          );
          Get.to(VendorBottomNavigationBar());
          message = data['message'] ?? 'Failed to update profile';
        }
      } catch (e) {
        message = 'An error occurred: $e';
        print('🔹 API Error: $e'); // Print error message
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    }


    GetVendorProgressBar? _getVendorProgressBar;
    GetVendorProgressBar? get getVendorProgressBar => _getVendorProgressBar;
    Future<void> fetchVendorProgressBar() async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? vendorId = prefs.getString('vendor_id');

      if (vendorId == null) {
        _isLoading = false;
        notifyListeners();
        return;
      }

      final response = await http.get(
        Uri.parse('https://shaadipartners.com/api/vendor-progress-bar.php?vendor_id=$vendorId'),
      );

      if (response.statusCode == 200) {
        print("vendor-progress-bar.php?vendor_id="+response.body.toString());
        _getVendorProgressBar = GetVendorProgressBar.fromJson(json.decode(response.body));
      }else{
        print("vendor-progress-bar.php?vendor_id="+response.body.toString());
      }

      _isLoading = false;
      notifyListeners();
    }



    File? _imageFile;
    String? _imageUrl;
    // bool _isLoading = false;

    File? get imageFile => _imageFile;
    String? get imageUrl => _imageUrl;
    // bool get isLoading => _isLoading;

    // Initialize from SharedPreferences
    Future<void> initializeImage() async {
      final prefs = await SharedPreferences.getInstance();
      _imageUrl = prefs.getString('profile_image');
      notifyListeners();
    }

    // Pick image from gallery
    Future<void> uppickImage() async {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        _imageFile = File(pickedFile.path);
        notifyListeners();
        await upuploadImage();
      }
    }

    // Upload image to server
    Future<void> upuploadImage() async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? vendorId = prefs.getString('vendor_id');
      if (_imageFile == null) return;

      try {
        _isLoading = true;
        notifyListeners();

        var request = http.MultipartRequest(
          'POST',
          Uri.parse('https://shaadipartners.com/api/update-profile-image.php'),
        );

        request.fields['vendor_id'] = vendorId!; // Replace with actual vendor ID
        request.files.add(
          await http.MultipartFile.fromPath(
            'pic',
            _imageFile!.path,
          ),
        );

        var response = await request.send();
        var responseData = await response.stream.bytesToString();

        if (response.statusCode == 200) {
          print(responseData);
          // Save image path to SharedPreferences
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('profile_image', _imageFile!.path);
          _imageUrl = _imageFile!.path;
        } else {
          throw Exception('Failed to upload image');
        }
      } catch (e) {
        print('Error uploading image: $e');
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    }

    Future<void> deleteExtraServices(BuildContext context,String extraServiseId) async {
      final prefs = await SharedPreferences.getInstance();
      String? vendorID = prefs.getString('vendor_id');
      var url = "https://shaadipartners.com/api/delete-extra-services.php?vendor_id=$vendorID&id=$extraServiseId";

        var response = await http.get(Uri.parse(url));
        if (response.statusCode == 200){
          print(response.body);
          CoolAlert.show(
            context: context,
            type: CoolAlertType.success,
            title: "Success",
            text: "Extra Service deleted successfully!",
            confirmBtnText: "OK",
            backgroundColor: Colors.green.shade100,
            loopAnimation: true,
            onConfirmBtnTap: () {
              getVendorVendorsExtraServicesByVendorId(vendorID!);
              Navigator.pop(context);
            },
          );
        }else{
          CoolAlert.show(
            context: context,
            type: CoolAlertType.error,
            title: "Error",
            text: "Some error occurred while deleting!",
            confirmBtnText: "Try Again",
            backgroundColor: Colors.red.shade100,
            loopAnimation: true,
          );
          print(response.body);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Some Error!'),
                backgroundColor: Colors.redAccent,));
        }
    }




  void reset() {
    _isInitialized = false;
    _filtercategoryData = null;
    notifyListeners();
  }

}

