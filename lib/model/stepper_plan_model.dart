class StepperPlanModel {
  String? status;
  String? message;
  List<Data>? data;

  StepperPlanModel({this.status, this.message, this.data});

  StepperPlanModel.fromJson(Map<String, dynamic> json) {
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
  String? pid;
  String? packageName;
  String? price;
  String? description;
  String? planDuration;
  String? image;
  String? dor;

  Data(
      {this.s0,
        this.s1,
        this.s2,
        this.s3,
        this.s4,
        this.s5,
        this.s6,
        this.pid,
        this.packageName,
        this.price,
        this.description,
        this.planDuration,
        this.image,
        this.dor});

  Data.fromJson(Map<String, dynamic> json) {
    s0 = json['0'];
    s1 = json['1'];
    s2 = json['2'];
    s3 = json['3'];
    s4 = json['4'];
    s5 = json['5'];
    s6 = json['6'];
    pid = json['pid'];
    packageName = json['package_name'];
    price = json['price'];
    description = json['description'];
    planDuration = json['plan_duration'];
    image = json['image'];
    dor = json['dor'];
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
    data['pid'] = this.pid;
    data['package_name'] = this.packageName;
    data['price'] = this.price;
    data['description'] = this.description;
    data['plan_duration'] = this.planDuration;
    data['image'] = this.image;
    data['dor'] = this.dor;
    return data;
  }
}
