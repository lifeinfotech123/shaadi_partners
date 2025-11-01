class GetAllVendors {
  String? status;
  String? message;
  List<Data>? data;

  GetAllVendors({this.status, this.message, this.data});

  GetAllVendors.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? vid;
  String? name;
  String? email;
  String? number;
  String? password;
  String? pan;
  String? addhar;
  String? state;
  String? categoryId;
  String? districtName;
  String? adminSubcat;
  String? aboutYou;
  String? interests;
  String? pic;
  String? instagram;
  String? facebook;
  String? youtube;
  String? twitter;
  String? price;
  String? planId;
  String? planStart;
  String? planEnd;
  String? dor;
  String? status;
  String? avgRating;
  String? packageName;

  Data(
      {this.vid,
        this.name,
        this.email,
        this.number,
        this.password,
        this.pan,
        this.addhar,
        this.state,
        this.categoryId,
        this.districtName,
        this.adminSubcat,
        this.aboutYou,
        this.interests,
        this.pic,
        this.instagram,
        this.facebook,
        this.youtube,
        this.twitter,
        this.price,
        this.planId,
        this.planStart,
        this.planEnd,
        this.dor,
        this.status,
        this.avgRating,
        this.packageName});

  Data.fromJson(Map<String, dynamic> json) {
    vid = json['vid'];
    name = json['name'];
    email = json['email'];
    number = json['number'];
    password = json['password'];
    pan = json['pan'];
    addhar = json['addhar'];
    state = json['state'];
    categoryId = json['category_id'];
    districtName = json['district_name'];
    adminSubcat = json['admin_subcat'];
    aboutYou = json['about_you'];
    interests = json['interests'];
    pic = json['pic'];
    instagram = json['instagram'];
    facebook = json['facebook'];
    youtube = json['youtube'];
    twitter = json['twitter'];
    price = json['price'];
    planId = json['plan_id'];
    planStart = json['plan_start'];
    planEnd = json['plan_end'];
    dor = json['dor'];
    status = json['status'];

    // Convert avgRating to round figure
    if (json['avg_rating'] != null) {
      double rating = double.tryParse(json['avg_rating'].toString()) ?? 0.0;
      avgRating = rating.round().toString(); // Rounds to nearest integer
    } else {
      avgRating = "0";
    }

    packageName = json['package_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['vid'] = vid;
    data['name'] = name;
    data['email'] = email;
    data['number'] = number;
    data['password'] = password;
    data['pan'] = pan;
    data['addhar'] = addhar;
    data['state'] = state;
    data['category_id'] = categoryId;
    data['district_name'] = districtName;
    data['admin_subcat'] = adminSubcat;
    data['about_you'] = aboutYou;
    data['interests'] = interests;
    data['pic'] = pic;
    data['instagram'] = instagram;
    data['facebook'] = facebook;
    data['youtube'] = youtube;
    data['twitter'] = twitter;
    data['price'] = price;
    data['plan_id'] = planId;
    data['plan_start'] = planStart;
    data['plan_end'] = planEnd;
    data['dor'] = dor;
    data['status'] = status;
    data['avg_rating'] = avgRating;
    data['package_name'] = packageName;
    return data;
  }
}
