class LatestTrend {
  final String id;
  final String name;
  final String details;
  final String pic;
  final DateTime date;

  LatestTrend({
    required this.id,
    required this.name,
    required this.details,
    required this.pic,
    required this.date,
  });

  factory LatestTrend.fromJson(Map<String, dynamic> json) {
    return LatestTrend(
      id: json['Latest_trend_category_id'],
      name: json['Latest_trend_category_name'],
      details: json['details'],
      pic: json['pic'],
      date: DateTime.parse(json['dor']),
    );
  }
}

class LatestTrendCategory {
  final String status;
  final String message;
  final List<LatestTrend> data;

  LatestTrendCategory({
    required this.status,
    required this.message,
    required this.data,
  });

  factory LatestTrendCategory.fromJson(Map<String, dynamic> json) {
    return LatestTrendCategory(
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List)
          .map((item) => LatestTrend.fromJson(item))
          .toList(),
    );
  }
}