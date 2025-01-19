class GetVendorExtraServicesByID {
  String? status;
  String? message;
  List<Data>? data;

  GetVendorExtraServicesByID({this.status, this.message, this.data});

  GetVendorExtraServicesByID.fromJson(Map<String, dynamic> json) {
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
  String? service;

  Data({this.s0, this.service});

  Data.fromJson(Map<String, dynamic> json) {
    s0 = json['0'];
    service = json['service'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['0'] = this.s0;
    data['service'] = this.service;
    return data;
  }
}
