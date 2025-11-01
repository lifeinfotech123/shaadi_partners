class PaymentModel {
  String? status;
  String? message;
  Data? data;

  PaymentModel({this.status, this.message, this.data});

  PaymentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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
  String? gatewayName;
  String? key;
  String? secret;

  Data({this.gatewayName, this.key, this.secret});

  Data.fromJson(Map<String, dynamic> json) {
    gatewayName = json['gateway_name'];
    key = json['key'];
    secret = json['secret'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['gateway_name'] = this.gatewayName;
    data['key'] = this.key;
    data['secret'] = this.secret;
    return data;
  }
}
