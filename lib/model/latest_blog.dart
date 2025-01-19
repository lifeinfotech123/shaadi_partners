class BlogModel {
  final String status;
  final String message;
  final List<BlogData> data;

  BlogModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory BlogModel.fromJson(Map<String, dynamic> json) {
    return BlogModel(
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List).map((item) => BlogData.fromJson(item)).toList(),
    );
  }
}

class BlogData {
  final String bid;
  final String title;
  final String pic;
  final String description;

  BlogData({
    required this.bid,
    required this.title,
    required this.pic,
    required this.description,
  });

  factory BlogData.fromJson(Map<String, dynamic> json) {
    return BlogData(
      bid: json['bid'],
      title: json['title'],
      pic: json['pic'],
      description: json['discription'],
    );
  }
}
