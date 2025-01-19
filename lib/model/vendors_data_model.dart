class VendorResponse {
  final String status;
  final String message;
  final List<Vendor> data;

  VendorResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory VendorResponse.fromJson(Map<String, dynamic> json) {
    return VendorResponse(
      status: json['status'],
      message: json['message'],
      data: List<Vendor>.from(json['data'].map((x) => Vendor.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data.map((x) => x.toJson()).toList(),
    };
  }
}

class Vendor {
  final String vid;
  final String name;
  final String email;
  final String number;
  final String password;
  final String pan;
  final String addhar;
  final String state;
  final String categoryId;
  final String districtName;
  final String? adminSubcat;
  final String aboutYou;
  final String interests;
  final String pic;
  final String instagram;
  final String facebook;
  final String youtube;
  final String twitter;
  final String price;
  final String planId;
  final String planStart;
  final String planEnd;
  final String dor;
  final String status;
  final String? rating;
  final String packageName;

  Vendor({
    required this.vid,
    required this.name,
    required this.email,
    required this.number,
    required this.password,
    required this.pan,
    required this.addhar,
    required this.state,
    required this.categoryId,
    required this.districtName,
    this.adminSubcat,
    required this.aboutYou,
    required this.interests,
    required this.pic,
    required this.instagram,
    required this.facebook,
    required this.youtube,
    required this.twitter,
    required this.price,
    required this.planId,
    required this.planStart,
    required this.planEnd,
    required this.dor,
    required this.status,
    this.rating,
    required this.packageName,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
      vid: json['vid'],
      name: json['name'],
      email: json['email'],
      number: json['number'],
      password: json['password'],
      pan: json['pan'],
      addhar: json['addhar'],
      state: json['state'],
      categoryId: json['category_id'],
      districtName: json['district_name'],
      adminSubcat: json['admin_subcat'],
      aboutYou: json['about_you'],
      interests: json['interests'],
      pic: json['pic'],
      instagram: json['instagram'],
      facebook: json['facebook'],
      youtube: json['youtube'],
      twitter: json['twitter'],
      price: json['price'],
      planId: json['plan_id'],
      planStart: json['plan_start'],
      planEnd: json['plan_end'],
      dor: json['dor'],
      status: json['status'],
      rating: json['rating'],
      packageName: json['package_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vid': vid,
      'name': name,
      'email': email,
      'number': number,
      'password': password,
      'pan': pan,
      'addhar': addhar,
      'state': state,
      'category_id': categoryId,
      'district_name': districtName,
      'admin_subcat': adminSubcat,
      'about_you': aboutYou,
      'interests': interests,
      'pic': pic,
      'instagram': instagram,
      'facebook': facebook,
      'youtube': youtube,
      'twitter': twitter,
      'price': price,
      'plan_id': planId,
      'plan_start': planStart,
      'plan_end': planEnd,
      'dor': dor,
      'status': status,
      'rating': rating,
      'package_name': packageName,
    };
  }
}