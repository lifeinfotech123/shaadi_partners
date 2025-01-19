class GetStateData {
  String? status;
  String? message;
  List<StateData>? data;

  GetStateData({this.status, this.message, this.data});

  GetStateData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <StateData>[];
      json['data'].forEach((v) {
        data!.add(StateData.fromJson(v));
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

class StateData {
  String? sid;
  String? stateName;

  StateData({this.sid, this.stateName});

  StateData.fromJson(Map<String, dynamic> json) {
    sid = json['sid'];
    stateName = json['state_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['sid'] = sid;
    data['state_name'] = stateName;
    return data;
  }
}
