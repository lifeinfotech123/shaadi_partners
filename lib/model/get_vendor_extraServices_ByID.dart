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
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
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
  String? id;

  Data({this.s0, this.service, this.id});

  Data.fromJson(Map<String, dynamic> json) {
    s0 = json['0'];
    service = json['service'];
    id = json['id']; // Make sure this matches the key in your JSON
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['0'] = this.s0;
    data['service'] = this.service;
    data['id'] = this.id; // Make sure this matches how you want it in the output JSON
    return data;
  }
}