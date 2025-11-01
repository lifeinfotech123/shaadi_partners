// class FilterDataCategoryId {
//   String? status;
//   String? message;
//   List<Data>? data;
//
//   FilterDataCategoryId({this.status, this.message, this.data});
//
//   FilterDataCategoryId.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     message = json['message'];
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['status'] = this.status;
//     data['message'] = this.message;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class Data {
//   String? s0;
//   String? s1;
//   String? s2;
//   String? s3;
//   String? s4;
//   String? s5;
//   String? s6;
//   String? s7;
//   String? s8;
//   String? s9;
//   String? n10;
//   String? s11;
//   String? s12;
//   String? s13;
//   String? s14;
//   String? s15;
//   String? s16;
//   String? s17;
//   String? s18;
//   String? s19;
//   String? s20;
//   String? s21;
//   String? s22;
//   String? s23;
//   String? n24;
//   String? s25;
//   String? s26;
//   String? s27;
//   String? vid;
//   String? name;
//   String? email;
//   String? number;
//   String? password;
//   String? pan;
//   String? addhar;
//   String? state;
//   String? categoryId;
//   String? districtName;
//   String? adminSubcat;
//   String? aboutYou;
//   String? interests;
//   String? pic;
//   String? instagram;
//   String? facebook;
//   String? youtube;
//   String? twitter;
//   String? price;
//   String? planId;
//   String? planStart;
//   String? planEnd;
//   String? dor;
//   String? status;
//   String? avgRating;
//   String? packageName;
//
//   Data(
//       {this.s0,
//         this.s1,
//         this.s2,
//         this.s3,
//         this.s4,
//         this.s5,
//         this.s6,
//         this.s7,
//         this.s8,
//         this.s9,
//         this.n10,
//         this.s11,
//         this.s12,
//         this.s13,
//         this.s14,
//         this.s15,
//         this.s16,
//         this.s17,
//         this.s18,
//         this.s19,
//         this.s20,
//         this.s21,
//         this.s22,
//         this.s23,
//         this.n24,
//         this.s25,
//         this.s26,
//         this.s27,
//         this.vid,
//         this.name,
//         this.email,
//         this.number,
//         this.password,
//         this.pan,
//         this.addhar,
//         this.state,
//         this.categoryId,
//         this.districtName,
//         this.adminSubcat,
//         this.aboutYou,
//         this.interests,
//         this.pic,
//         this.instagram,
//         this.facebook,
//         this.youtube,
//         this.twitter,
//         this.price,
//         this.planId,
//         this.planStart,
//         this.planEnd,
//         this.dor,
//         this.status,
//         this.avgRating,
//         this.packageName});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     s0 = json['0'];
//     s1 = json['1'];
//     s2 = json['2'];
//     s3 = json['3'];
//     s4 = json['4'];
//     s5 = json['5'];
//     s6 = json['6'];
//     s7 = json['7'];
//     s8 = json['8'];
//     s9 = json['9'];
//     n10 = json['10'];
//     s11 = json['11'];
//     s12 = json['12'];
//     s13 = json['13'];
//     s14 = json['14'];
//     s15 = json['15'];
//     s16 = json['16'];
//     s17 = json['17'];
//     s18 = json['18'];
//     s19 = json['19'];
//     s20 = json['20'];
//     s21 = json['21'];
//     s22 = json['22'];
//     s23 = json['23'];
//     n24 = json['24'];
//     s25 = json['25'];
//     s26 = json['26'];
//     s27 = json['27'];
//     vid = json['vid'];
//     name = json['name'];
//     email = json['email'];
//     number = json['number'];
//     password = json['password'];
//     pan = json['pan'];
//     addhar = json['addhar'];
//     state = json['state'];
//     categoryId = json['category_id'];
//     districtName = json['district_name'];
//     adminSubcat = json['admin_subcat'];
//     aboutYou = json['about_you'];
//     interests = json['interests'];
//     pic = json['pic'];
//     instagram = json['instagram'];
//     facebook = json['facebook'];
//     youtube = json['youtube'];
//     twitter = json['twitter'];
//     price = json['price'];
//     planId = json['plan_id'];
//     planStart = json['plan_start'];
//     planEnd = json['plan_end'];
//     dor = json['dor'];
//     status = json['status'];
//     avgRating = json['avgRating'];
//     packageName = json['package_name'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['0'] = this.s0;
//     data['1'] = this.s1;
//     data['2'] = this.s2;
//     data['3'] = this.s3;
//     data['4'] = this.s4;
//     data['5'] = this.s5;
//     data['6'] = this.s6;
//     data['7'] = this.s7;
//     data['8'] = this.s8;
//     data['9'] = this.s9;
//     data['10'] = this.n10;
//     data['11'] = this.s11;
//     data['12'] = this.s12;
//     data['13'] = this.s13;
//     data['14'] = this.s14;
//     data['15'] = this.s15;
//     data['16'] = this.s16;
//     data['17'] = this.s17;
//     data['18'] = this.s18;
//     data['19'] = this.s19;
//     data['20'] = this.s20;
//     data['21'] = this.s21;
//     data['22'] = this.s22;
//     data['23'] = this.s23;
//     data['24'] = this.n24;
//     data['25'] = this.s25;
//     data['26'] = this.s26;
//     data['27'] = this.s27;
//     data['vid'] = this.vid;
//     data['name'] = this.name;
//     data['email'] = this.email;
//     data['number'] = this.number;
//     data['password'] = this.password;
//     data['pan'] = this.pan;
//     data['addhar'] = this.addhar;
//     data['state'] = this.state;
//     data['category_id'] = this.categoryId;
//     data['district_name'] = this.districtName;
//     data['admin_subcat'] = this.adminSubcat;
//     data['about_you'] = this.aboutYou;
//     data['interests'] = this.interests;
//     data['pic'] = this.pic;
//     data['instagram'] = this.instagram;
//     data['facebook'] = this.facebook;
//     data['youtube'] = this.youtube;
//     data['twitter'] = this.twitter;
//     data['price'] = this.price;
//     data['plan_id'] = this.planId;
//     data['plan_start'] = this.planStart;
//     data['plan_end'] = this.planEnd;
//     data['dor'] = this.dor;
//     data['status'] = this.status;
//     data['avgRating'] = this.avgRating;
//     data['package_name'] = this.packageName;
//     return data;
//   }
// }


class FilterDataCategoryId {
  String? status;
  String? message;
  List<Data>? data;

  FilterDataCategoryId({this.status, this.message, this.data});

  FilterDataCategoryId.fromJson(Map<String, dynamic> json) {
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
  String? review_count;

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
        this.packageName,
        this.review_count,
      });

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
    review_count = json['review_count'];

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
    data['review_count'] = review_count;
    return data;
  }
}
