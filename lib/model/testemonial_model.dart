class TestimonialModel {
  String? status;
  String? message;
  List<TestimonialData>? testimonials;

  TestimonialModel({this.status, this.message, this.testimonials});

  TestimonialModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      testimonials = <TestimonialData>[];
      json['data'].forEach((v) {
        testimonials!.add(TestimonialData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (testimonials != null) {
      data['data'] = testimonials!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TestimonialData {
  String? id;
  String? name;
  String? comment;
  String? imageUrl;

  TestimonialData({this.id, this.name, this.comment, this.imageUrl});

  TestimonialData.fromJson(Map<String, dynamic> json) {
    id = json['tid'];
    name = json['title'];
    comment = json['details'];
    imageUrl = json['image'];
  }

  Map<String, dynamic> toJson() {
    return {
      'tid': id,
      'title': name,
      'details': comment,
      'image': imageUrl,
    };
  }
}
