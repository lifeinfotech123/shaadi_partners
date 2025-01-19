class GetDataByVendorID {
  String? status;
  String? message;
  Data? data;

  GetDataByVendorID({this.status, this.message, this.data});

  GetDataByVendorID.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? s0;
  String? s1;
  String? s2;
  String? s3;
  String? s4;
  String? s5;
  String? s6;
  String? s7;
  String? s8;
  String? n9;
  String? s10;
  String? s11;
  String? s12;
  String? s13;
  String? s14;
  String? s15;
  String? s16;
  String? s17;
  String? s18;
  String? s19;
  String? s20;
  String? s21;
  String? s22;
  String? vid;
  String? name;
  String? email;
  String? number;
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

  Data(
      {this.s0,
        this.s1,
        this.s2,
        this.s3,
        this.s4,
        this.s5,
        this.s6,
        this.s7,
        this.s8,
        this.n9,
        this.s10,
        this.s11,
        this.s12,
        this.s13,
        this.s14,
        this.s15,
        this.s16,
        this.s17,
        this.s18,
        this.s19,
        this.s20,
        this.s21,
        this.s22,
        this.vid,
        this.name,
        this.email,
        this.number,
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

  Data.fromJson(Map<String, dynamic> json) {
    s0 = json['0'];
    s1 = json['1'];
    s2 = json['2'];
    s3 = json['3'];
    s4 = json['4'];
    s5 = json['5'];
    s6 = json['6'];
    s7 = json['7'];
    s8 = json['8'];
    n9 = json['9'];
    s10 = json['10'];
    s11 = json['11'];
    s12 = json['12'];
    s13 = json['13'];
    s14 = json['14'];
    s15 = json['15'];
    s16 = json['16'];
    s17 = json['17'];
    s18 = json['18'];
    s19 = json['19'];
    s20 = json['20'];
    s21 = json['21'];
    s22 = json['22'];
    vid = json['vid'];
    name = json['name'];
    email = json['email'];
    number = json['number'];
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
    data['0'] = this.s0;
    data['1'] = this.s1;
    data['2'] = this.s2;
    data['3'] = this.s3;
    data['4'] = this.s4;
    data['5'] = this.s5;
    data['6'] = this.s6;
    data['7'] = this.s7;
    data['8'] = this.s8;
    data['9'] = this.n9;
    data['10'] = this.s10;
    data['11'] = this.s11;
    data['12'] = this.s12;
    data['13'] = this.s13;
    data['14'] = this.s14;
    data['15'] = this.s15;
    data['16'] = this.s16;
    data['17'] = this.s17;
    data['18'] = this.s18;
    data['19'] = this.s19;
    data['20'] = this.s20;
    data['21'] = this.s21;
    data['22'] = this.s22;
    data['vid'] = this.vid;
    data['name'] = this.name;
    data['email'] = this.email;
    data['number'] = this.number;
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
