// class OurAmazingWork {
//   String? status;
//   String? message;
//   List<Data>? data;
//
//   OurAmazingWork({this.status, this.message, this.data});
//
//   OurAmazingWork.fromJson(Map<String, dynamic> json) {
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
//   String? oid;
//   String? pic;
//   String? dor;
//
//   Data({this.s0, this.s1, this.s2, this.oid, this.pic, this.dor});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     s0 = json['0'];
//     s1 = json['1'];
//     s2 = json['2'];
//     oid = json['oid'];
//     pic = json['pic'];
//     dor = json['dor'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['0'] = this.s0;
//     data['1'] = this.s1;
//     data['2'] = this.s2;
//     data['oid'] = this.oid;
//     data['pic'] = this.pic;
//     data['dor'] = this.dor;
//     return data;
//   }
// }

class OurAmazingWork {
  String? status;
  String? message;
  List<Data>? data;

  OurAmazingWork({this.status, this.message, this.data});

  OurAmazingWork.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = {};
    data['status'] = status;
    data['message'] = message;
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
  String? oid;
  String? pic;
  String? dor;

  Data({this.s0, this.s1, this.s2, this.oid, this.pic, this.dor});

  Data.fromJson(Map<String, dynamic> json) {
    s0 = json['0'];
    s1 = json['1'];
    s2 = json['2'];
    oid = json['oid'];
    pic = json['pic'];
    dor = json['dor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['0'] = s0;
    data['1'] = s1;
    data['2'] = s2;
    data['oid'] = oid;
    data['pic'] = pic;
    data['dor'] = dor;
    return data;
  }
}
