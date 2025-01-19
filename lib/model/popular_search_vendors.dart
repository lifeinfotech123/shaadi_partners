class PopularSearchResponse {
  final String status;
  final String message;
  final List<SearchItem> data;

  PopularSearchResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory PopularSearchResponse.fromJson(Map<String, dynamic> json) {
    return PopularSearchResponse(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: (json['data'] as List)
          .map((item) => SearchItem.fromJson(item))
          .toList(),
    );
  }
}

class SearchItem {
  final String pid;
  final String title;
  final String details;
  final String pic;
  final String dor;

  SearchItem({
    required this.pid,
    required this.title,
    required this.details,
    required this.pic,
    required this.dor,
  });

  factory SearchItem.fromJson(Map<String, dynamic> json) {
    return SearchItem(
      pid: json['pid'] ?? '',
      title: json['tittle'] ?? '', // Note: API has a typo in 'tittle'
      details: json['details'] ?? '',
      pic: json['pic'] ?? '',
      dor: json['dor'] ?? '',
    );
  }
}