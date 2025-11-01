class GetCityData {
  String? status;
  String? message;
  List<CityData>? data;

  GetCityData({this.status, this.message, this.data});

  GetCityData.fromJson(Map<String, dynamic> json) {
    status = json['status'] as String?;
    message = json['message'] as String?;
    if (json['data'] != null && json['data'] is List) {
      data = (json['data'] as List)
          .map((v) => CityData.fromJson(v as Map<String, dynamic>))
          .toList();

      // Sort the list by districtName in alphabetical order
      data!.sort((a, b) => (a.districtName ?? "").compareTo(b.districtName ?? ""));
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

class CityData {
  String? did;
  String? districtName;
  String? stateId;
  String? dor;

  CityData({
    this.did,
    this.districtName,
    this.stateId,
    this.dor,
  });

  CityData.fromJson(Map<String, dynamic> json) {
    did = json['did']?.toString();
    districtName = json['district_name']?.toString();
    stateId = json['state_id']?.toString();
    dor = json['dor']?.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      'did': did,
      'district_name': districtName,
      'state_id': stateId,
      'dor': dor,
    };
  }
}
