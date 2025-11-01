class GetVendorProgressBar {
  String? status;
  String? message;
  List<VendorProgressBaData>? data;
  int? nullFieldsCount;
  int? filledFieldsCount;
  int? totalFields;

  GetVendorProgressBar(
      {this.status,
        this.message,
        this.data,
        this.nullFieldsCount,
        this.filledFieldsCount,
        this.totalFields});

  GetVendorProgressBar.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <VendorProgressBaData>[];
      json['data'].forEach((v) {
        data!.add(new VendorProgressBaData.fromJson(v));
      });
    }
    nullFieldsCount = json['null_fields_count'];
    filledFieldsCount = json['filled_fields_count'];
    totalFields = json['total_fields'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['null_fields_count'] = this.nullFieldsCount;
    data['filled_fields_count'] = this.filledFieldsCount;
    data['total_fields'] = this.totalFields;
    return data;
  }
}

class VendorProgressBaData {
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

  VendorProgressBaData(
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
        this.status});

  VendorProgressBaData.fromJson(Map<String, dynamic> json) {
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['vid'] = this.vid;
    data['name'] = this.name;
    data['email'] = this.email;
    data['number'] = this.number;
    data['password'] = this.password;
    data['pan'] = this.pan;
    data['addhar'] = this.addhar;
    data['state'] = this.state;
    data['category_id'] = this.categoryId;
    data['district_name'] = this.districtName;
    data['admin_subcat'] = this.adminSubcat;
    data['about_you'] = this.aboutYou;
    data['interests'] = this.interests;
    data['pic'] = this.pic;
    data['instagram'] = this.instagram;
    data['facebook'] = this.facebook;
    data['youtube'] = this.youtube;
    data['twitter'] = this.twitter;
    data['price'] = this.price;
    data['plan_id'] = this.planId;
    data['plan_start'] = this.planStart;
    data['plan_end'] = this.planEnd;
    data['dor'] = this.dor;
    data['status'] = this.status;
    return data;
  }
}
