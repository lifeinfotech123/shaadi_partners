class GetReviewByVendorID {
  String? status;
  String? message;
  List<Data>? data;

  GetReviewByVendorID({this.status, this.message, this.data});

  GetReviewByVendorID.fromJson(Map<String, dynamic> json) {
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
  String? s0;
  String? s1;
  String? s2;
  String? s3;
  String? s4;
  String? s5;
  String? s6;
  String? s7;
  String? s8;
  String? rid;
  String? vendorId;
  String? name;
  String? email;
  String? number;
  String? eventDate;
  String? message;
  String? rating;
  String? date;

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
        this.rid,
        this.vendorId,
        this.name,
        this.email,
        this.number,
        this.eventDate,
        this.message,
        this.rating,
        this.date});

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
    rid = json['rid'];
    vendorId = json['vendor_id'];
    name = json['name'];
    email = json['email'];
    number = json['number'];
    eventDate = json['event_date'];
    message = json['message'];
    rating = json['rating'];
    date = json['date'];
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
    data['rid'] = this.rid;
    data['vendor_id'] = this.vendorId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['number'] = this.number;
    data['event_date'] = this.eventDate;
    data['message'] = this.message;
    data['rating'] = this.rating;
    data['date'] = this.date;
    return data;
  }
}
