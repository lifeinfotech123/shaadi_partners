import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shadi_flutter_master/model/getVendorGalleryImagesByID.dart';
import 'package:shadi_flutter_master/model/get_review_by_vendorID.dart';

import '../model/city_data.dart';
import '../model/filterdata_by_categoryID.dart';
import '../model/get_data_by_vendorID.dart';
import '../model/get_vendor_contactUS_byID.dart';
import '../model/get_vendor_extraServices_ByID.dart';
import '../model/get_vendor_vedios_by_ID.dart';
import '../model/latest_blog.dart';
import '../model/latest_trend_category.dart';
import '../model/our_amazing_work.dart';
import '../model/popular_search_vendors.dart';
import '../model/state_data.dart';


import 'package:flutter/material.dart';


import '../model/stepper_plan_model.dart';
import '../model/vendor_category_api.dart';
import '../model/vendors_data_model.dart';
enum RegistrationStatus { initial, success, failed }
class VendorRegistrationProvider extends ChangeNotifier {

  Map<String, bool> checkboxValues = {
    'Heena Mehdi Design': false,
    'Maani Mehdi Design': false,
    'Tattoo Artist': false,
    'Bridal Mehdi Artist': false,
  };

  // Selected image
  XFile? _selectedImage;
  XFile? get selectedImage => _selectedImage;

  // Update checkbox value
  void updateCheckboxValue(String title, bool value) {
    checkboxValues[title] = value;
    notifyListeners();
  }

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
        Uri.parse("https://shaadipartners.com/api/get-city-api.php?state_id=$state_id"),
      );

      if (response.statusCode == 200) {
        // Clean the response by taking only the first valid JSON object
        String cleanResponse = response.body;
        if (cleanResponse.contains('}{')) {
          cleanResponse = cleanResponse.substring(0, cleanResponse.indexOf('}{') + 1);
        }

        final jsonData = json.decode(cleanResponse);
        if (jsonData['status'] == 'success' && jsonData['data'] != null) {
          final List<dynamic> cityList = jsonData['data'] as List;
          _cities = cityList.map((city) => CityData.fromJson(city)).toList();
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
        print("this the category i want to work"+response.body.toString());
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

    try {
      final response = await http.post(
        Uri.parse("https://shaadipartners.com/api/vendor-register-api.php"),
        body: body,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("vendor registration::::::::::::::::::"+response.body.toString());
        final responseData = json.decode(response.body);
        if (responseData['status'] == 'success') {
          print("vendor registration::::::::::::::::::"+response.body.toString());
          _registrationStatus = RegistrationStatus.success;
          _errorMessage = null;
        } else {
          _registrationStatus = RegistrationStatus.failed;
          _errorMessage = responseData['message'] ?? 'Registration failed';
        }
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
    required String vendorId,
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

      request.fields['vendor_id'] = vendorId;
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

      var response = await request.send();
      var responseData = await response.stream.bytesToString();
      var decodedResponse = json.decode(responseData);

      if (response.statusCode == 200 || response.statusCode == 201) {

        if (decodedResponse['status'] == 'success') {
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
        'vendor_id': vendorId,
        'pan_no': panNo,
        'aadhaar_no': aadhaarNo,
        'price': price,
      };

      var response = await http.post(
        Uri.parse('https://shaadipartners.com/api/vender-register-step-3.php'),
        body: body,
      );

      final responseData = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (responseData['status'] == 'success') {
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
  StepperPlanModel? _stepperPlanModel;
  StepperPlanModel? get stepperPlanModel  => _stepperPlanModel;
  Future<void> fetchVendorPlanStepFour() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      var response = await http.get(Uri.parse('https://shaadipartners.com/api/get-plan.php'));
      print("Response status code: ${response.statusCode}");

      if (response.statusCode == 200) {
        print('fetchVendorPlanStepFour:::::::::::'+response.body.toString());
        final jsonData = json.decode(response.body);
        _stepperPlanModel = StepperPlanModel.fromJson(jsonData);
      } else {
        _error = 'Failed to load data. Status code: ${response.statusCode}';
      }
    } catch (e) {
      _error = 'An error occurred: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  



  //--------------Api to show all the vendors--------------------------
  VendorResponse? _vendorResponse;
  VendorResponse? get vendorResponse => _vendorResponse;

  Future<void> getAllVendorsData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse(
            "https://shaadipartners.com/api/get-vendor-by-city&category.php?&district_name=Unnao"


        ),
      );

      if (response.statusCode == 200) {
        print("the response of all vensors data"+response.body.toString());
        final jsonData = json.decode(response.body);
        _vendorResponse = VendorResponse.fromJson(jsonData);
      } else {
        throw Exception('Failed to load vendors: ${response.reasonPhrase}');
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      _isLoading = false;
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
      final url = Uri.parse('https://shaadipartners.com/api/latest-cateogry.php');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        print('response of the :::::::::::::::'+ response.body.toString());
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
      final url = Uri.parse('https://shaadipartners.com/api/get-popular-search-city.php');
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
        print("amazing work ::::::::::::::::"+response.body.toString());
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
        print("Error: Failed to fetch blogs, Status Code: ${response.statusCode}");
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

  Future<void> getDatabyCategory(String categoryID) async {
    // Remove the _isInitialized check to allow refreshing
    try {
      _isLoading = true;
      notifyListeners();

      final response = await http.get(
        Uri.parse(
          'https://shaadipartners.com/api/get-vendor-by-city&category.php?category_id=$categoryID',
        ),
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        _filtercategoryData = FilterDataCategoryId.fromJson(jsonData);
      } else {
        print("Error: Failed to fetch vendors, Status Code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching vendors: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }



  GetDataByVendorID? _getDetailByVendorID;
  GetDataByVendorID? get vendorDetail => _getDetailByVendorID;

  Future<void> getDetailByVendorId(String vendorID) async {

    try {
      _isLoading = true;
      notifyListeners();

      final response = await http.get(
        Uri.parse(
          'https://shaadipartners.com/api/get-vendor-detail.php?vendor_id=$vendorID',
        ),
      );

      if (response.statusCode == 200) {
        print("getDetailByVendorId:::::::::::::"+response.body.toString());
        final jsonData = jsonDecode(response.body);
        _getDetailByVendorID = GetDataByVendorID.fromJson(jsonData);
        await getReviewByVendorId(vendorID);
        await getVendorGalleryImagesByVendorId(vendorID);
        await getVendorContactUsByVendorId(vendorID);
        await getVendorVideosByVendorId(vendorID);
        await getVendorVendorsExtraServicesByVendorId(vendorID);
      } else {
        print("Error: Failed to fetch vendors, Status Code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching vendor details: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

//---------------------------------------////------------------------------------

  GetReviewByVendorID? _reviewByVendorID;
  GetReviewByVendorID? get reviewByVendorID  => _reviewByVendorID;
  Future<void> getReviewByVendorId(String vendorID) async {
    String url = 'https://shaadipartners.com/api/get-review-vendor.php?vendor_id=$vendorID';
    try {
      final response = await http.get(
        Uri.parse(url),
      );

      print("::::::::::::::::::::::"+url);
      if (response.statusCode == 200) {
        print('getReviewByVendorId::::::::::::'+response.body.toString());
        _reviewByVendorID = GetReviewByVendorID.fromJson(json.decode(response.body));
        notifyListeners(); // Notify listeners to rebuild the UI
      } else {
        print("Error: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    }
  }

  //-------------------

  GetVendorGalleryImagesByID? _getVendorGalleryImagesByID;
  GetVendorGalleryImagesByID? get getVendorGalleryImagesByID  => _getVendorGalleryImagesByID;
  Future<void> getVendorGalleryImagesByVendorId(String vendorID) async{
    print("getVendorGalleryImagesByVendorId");
    final response = await http.get(
      Uri.parse(
        'https://shaadipartners.com/api/get-vendor-gallery-img.php?vendor_id=$vendorID',
        // 'https://shaadipartners.com/api/get-vendor-gallery-img.php?vendor_id=38',
      ),
    );

    if(response.statusCode == 200){
      print("getVendorGalleryImagesByVendorId"+response.body.toString());
      _getVendorGalleryImagesByID = GetVendorGalleryImagesByID.fromJson(json.decode(response.body));
    }else{
      print(response.body.toString());
    }

  }

  GetVendorContactUsByID? _getVendorContactUsByID;
  GetVendorContactUsByID? get getVendorContactUsByID  => _getVendorContactUsByID;
  Future<void> getVendorContactUsByVendorId(String vendorID) async{
    print('getVendorContactUsByVendorId');
    final response = await http.get(
      Uri.parse(
        'https://shaadipartners.com/api/get-vendor-contact-us-detail.php?vendor_id=$vendorID',
        // 'https://shaadipartners.com/api/get-vendor-contact-us-detail.php?vendor_id=38',
      ),
    );

    if(response.statusCode == 200){
      print("getVendorContactUsByVendorId"+response.body.toString());
      _getVendorContactUsByID = GetVendorContactUsByID.fromJson(json.decode(response.body));
    }else{
      print(response.body.toString());
    }

  }


  GetVendorVideoByID? _getVendorVideoByID;
  GetVendorVideoByID?  get getVendorVideoByID  => _getVendorVideoByID;
  Future<void> getVendorVideosByVendorId(String vendorID) async{
    print('getVendorVideosByVendorId');
    final response = await http.get(
      Uri.parse(
        'https://shaadipartners.com/api/get-vendor-videos.php?vendor_id=$vendorID',
        // 'https://shaadipartners.com/api/get-vendor-videos.php?vendor_id=38',
      ),
    );

    if(response.statusCode == 200){
      print("getVendorVideosByVendorId"+response.body.toString());
      _getVendorVideoByID = GetVendorVideoByID.fromJson(json.decode(response.body));
    }else{
      print(response.body.toString());
    }

  }

  GetVendorExtraServicesByID? _getVendorExtraServicesByID;
  GetVendorExtraServicesByID? get getVendorExtraServicesByID  => _getVendorExtraServicesByID;
  Future<void> getVendorVendorsExtraServicesByVendorId(String vendorID) async{
    print('getVendorVendorsExtraServicesByVendorId');
    final response = await http.get(
      Uri.parse(
        'https://shaadipartners.com/api/get-vendor-extra-services.php?vendor_id=$vendorID',
        // 'https://shaadipartners.com/api/get-vendor-extra-services.php?vendor_id=38',
      ),
    );

    if(response.statusCode == 200){
      print("getVendorVendorsExtraServicesByVendorId"+response.body.toString());
      _getVendorExtraServicesByID = GetVendorExtraServicesByID.fromJson(json.decode(response.body));
    }else{
      print(response.body.toString());
    }

  }



  Future<void> submitTheReviewOfVendor(
      String vendorID,
      String name,
      String email,
      String mobile,
      String message,
      String rateValue,
      String date,
      ) async {
    var body = {
      "vender_id": vendorID,
      "name": name,
      "email": email,
      "mobile_no": mobile,
      "message": message,
      "rating": rateValue,
      "event_date": date,
    };

    try {
      var response = await http.post(
        Uri.parse('https://shaadipartners.com/api/customer-post-review.php'),
        body: body,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("Response: ${response.body}");
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    }
  }


  Future<void> geniesSubmit({
    required String name,
    required String email,
    required String address,
    required String serviceDate,
    required String budget,
    required String details,
  }) async {
    final body = {
      "name": name,
      "email": email,
      "address": address,
      "service_date": serviceDate,
      "budget": budget,
      "details": details,
    };

    try {
      final response = await http.post(
        Uri.parse("https://shaadipartners.com/api/add-gennie.php"),
        body: body,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        if (responseBody['success'] == true) {
          // Handle success response
          print("Form submitted successfully");
        } else {
          // Handle API error
          print("API error: ${responseBody['message']}");
        }
      } else {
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

      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.body.toString());
        var responseData = json.decode(response.body);
        if (responseData['status'] == 'success') {
          print(response.body.toString());
          // Save login details or token if required
          print('Login successful: ${responseData['message']}');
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
      print('Error: $e');
      return false;
    } finally {
      notifyListeners();
    }
  }














  // Reset method to allow fetching data again if needed
  void reset() {
    _isInitialized = false;
    _filtercategoryData = null;
    notifyListeners();
  }




}

