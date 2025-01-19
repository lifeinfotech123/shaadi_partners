class VendorCategoryApi {
  String? status;
  String? message;
  List<Data>? data;

  VendorCategoryApi({this.status, this.message, this.data});

  VendorCategoryApi.fromJson(Map<String, dynamic> json) {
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
  String? adminCid;
  String? adminCatname;
  String? pic;
  String? dor;

  Data({this.adminCid, this.adminCatname, this.pic, this.dor});

  Data.fromJson(Map<String, dynamic> json) {
    adminCid = json['admin_cid'];
    adminCatname = json['admin_catname'];
    pic = json['pic'];
    dor = json['dor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['admin_cid'] = this.adminCid;
    data['admin_catname'] = this.adminCatname;
    data['pic'] = this.pic;
    data['dor'] = this.dor;
    return data;
  }
}
