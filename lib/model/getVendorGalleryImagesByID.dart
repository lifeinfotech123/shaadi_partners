class GetVendorGalleryImagesByID {
  String? status;
  String? message;
  List<Data>? data;

  GetVendorGalleryImagesByID({this.status, this.message, this.data});

  GetVendorGalleryImagesByID.fromJson(Map<String, dynamic> json) {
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
  String? pic;

  Data({this.s0, this.pic});

  Data.fromJson(Map<String, dynamic> json) {
    s0 = json['0'];
    pic = json['pic'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['0'] = this.s0;
    data['pic'] = this.pic;
    return data;
  }
}
