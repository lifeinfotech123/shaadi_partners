class GetVendorShowleadaccordingleadstatus {
  String? status;
  String? message;
  List<GetVendorShowleadaccordingleadstatusData>? data;

  GetVendorShowleadaccordingleadstatus({this.status, this.message, this.data});

  GetVendorShowleadaccordingleadstatus.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <GetVendorShowleadaccordingleadstatusData>[];
      json['data'].forEach((v) {
        data!.add(new GetVendorShowleadaccordingleadstatusData.fromJson(v));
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

class GetVendorShowleadaccordingleadstatusData {
  String? s0;
  String? s1;
  String? s2;
  String? s3;
  String? s4;
  String? s5;
  String? s6;
  String? s7;
  String? s8;
  String? s9;
  String? vcid;
  String? venderId;
  String? name;
  String? email;
  String? number;
  String? serviceDate;
  String? budget;
  String? details;
  String? isTransferred;
  String? vendorCurrentStatus;

  GetVendorShowleadaccordingleadstatusData(
      {this.s0,
        this.s1,
        this.s2,
        this.s3,
        this.s4,
        this.s5,
        this.s6,
        this.s7,
        this.s8,
        this.s9,
        this.vcid,
        this.venderId,
        this.name,
        this.email,
        this.number,
        this.serviceDate,
        this.budget,
        this.details,
        this.isTransferred,
        this.vendorCurrentStatus});

  GetVendorShowleadaccordingleadstatusData.fromJson(Map<String, dynamic> json) {
    s0 = json['0'];
    s1 = json['1'];
    s2 = json['2'];
    s3 = json['3'];
    s4 = json['4'];
    s5 = json['5'];
    s6 = json['6'];
    s7 = json['7'];
    s8 = json['8'];
    s9 = json['9'];
    vcid = json['vcid'];
    venderId = json['vender_id'];
    name = json['name'];
    email = json['email'];
    number = json['number'];
    serviceDate = json['Service_Date'];
    budget = json['Budget'];
    details = json['Details'];
    isTransferred = json['is_transferred'];
    vendorCurrentStatus = json['vendor_current_status'];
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
    data['9'] = this.s9;
    data['vcid'] = this.vcid;
    data['vender_id'] = this.venderId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['number'] = this.number;
    data['Service_Date'] = this.serviceDate;
    data['Budget'] = this.budget;
    data['Details'] = this.details;
    data['is_transferred'] = this.isTransferred;
    data['vendor_current_status'] = this.vendorCurrentStatus;
    return data;
  }
}
