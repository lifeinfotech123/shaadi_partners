class CheckBoxSelect {
  String? status;
  String? message;
  List<CheckBoxSelectData>? data;

  CheckBoxSelect({this.status, this.message, this.data});

  CheckBoxSelect.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CheckBoxSelectData>[];
      json['data'].forEach((v) {
        data!.add(new CheckBoxSelectData.fromJson(v));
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

class CheckBoxSelectData {
  String? s0;
  String? s1;
  String? s2;
  String? s3;
  String? s4;
  String? adminSubcatId;
  String? subcatName;
  String? adminCatid;
  String? pic;
  String? dor;

  CheckBoxSelectData(
      {this.s0,
        this.s1,
        this.s2,
        this.s3,
        this.s4,
        this.adminSubcatId,
        this.subcatName,
        this.adminCatid,
        this.pic,
        this.dor});

  CheckBoxSelectData.fromJson(Map<String, dynamic> json) {
    s0 = json['0'];
    s1 = json['1'];
    s2 = json['2'];
    s3 = json['3'];
    s4 = json['4'];
    adminSubcatId = json['admin_subcat_id'];
    subcatName = json['subcat_name'];
    adminCatid = json['admin_catid'];
    pic = json['pic'];
    dor = json['dor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['0'] = this.s0;
    data['1'] = this.s1;
    data['2'] = this.s2;
    data['3'] = this.s3;
    data['4'] = this.s4;
    data['admin_subcat_id'] = this.adminSubcatId;
    data['subcat_name'] = this.subcatName;
    data['admin_catid'] = this.adminCatid;
    data['pic'] = this.pic;
    data['dor'] = this.dor;
    return data;
  }
}
