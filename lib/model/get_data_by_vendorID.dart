class GetDataByVendorID {
  String? status;
  String? message;
  Data? data;

  GetDataByVendorID({this.status, this.message, this.data});

  GetDataByVendorID.fromJson(Map<String, dynamic> json) {
    status = json['status']?.toString();
    message = json['message']?.toString();
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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
  String? n10;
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
  String? state_name;

  Data({
    this.s0,
    this.s1,
    this.s2,
    this.s3,
    this.s4,
    this.s5,
    this.s6,
    this.s7,
    this.s8,
    this.n9,
    this.n10,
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
    this.status,
    this.state_name
  });

  Data.fromJson(Map<String, dynamic> json) {
    try {
      s0 = json['0']?.toString();
      s1 = json['1']?.toString();
      s2 = json['2']?.toString();
      s3 = json['3']?.toString();
      s4 = json['4']?.toString();
      s5 = json['5']?.toString();
      s6 = json['6']?.toString();
      s7 = json['7']?.toString();
      s8 = json['8']?.toString();
      n9 = json['9']?.toString();
      n10 = json['10']?.toString();
      s11 = json['11']?.toString();
      s12 = json['12']?.toString();
      s13 = json['13']?.toString();
      s14 = json['14']?.toString();
      s15 = json['15']?.toString();
      s16 = json['16']?.toString();
      s17 = json['17']?.toString();
      s18 = json['18']?.toString();
      s19 = json['19']?.toString();
      s20 = json['20']?.toString();
      s21 = json['21']?.toString();
      s22 = json['22']?.toString();
      vid = json['vid']?.toString();
      name = json['name']?.toString();
      email = json['email']?.toString();
      number = json['number']?.toString();
      pan = json['pan']?.toString();
      addhar = json['addhar']?.toString();
      state = json['state']?.toString();
      categoryId = json['category_id']?.toString();
      districtName = json['district_name']?.toString();
      adminSubcat = json['admin_subcat']?.toString();
      aboutYou = json['about_you']?.toString();
      interests = json['interests']?.toString();
      pic = json['pic']?.toString();
      instagram = json['instagram']?.toString();
      facebook = json['facebook']?.toString();
      youtube = json['youtube']?.toString();
      twitter = json['twitter']?.toString();
      price = json['price']?.toString();
      planId = json['plan_id']?.toString();
      planStart = json['plan_start']?.toString();
      planEnd = json['plan_end']?.toString();
      dor = json['dor']?.toString();
      status = json['status']?.toString();
      state_name = json['state_name']?.toString();
    } catch (e) {
      print('Error parsing Data model: $e');
      print(json);
    }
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
    data['10'] = this.n10;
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
    data['state_name'] = this.state_name;
    return data;
  }
}