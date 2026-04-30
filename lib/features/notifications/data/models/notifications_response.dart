import 'package:hulul/features/auth/data/models/base_response.dart';

class NotificationsResponse extends BaseResponse {
  final NotificationData data;

  NotificationsResponse({
    required super.success,
    required super.message,
    required this.data,
  });

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) {
    return NotificationsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: NotificationData.fromJson(json['data'] ?? {}),
    );
  }
}

class NotificationData {
  final List<NotificationItem> notifications;
  final Links? links;
  final Meta? meta;

  NotificationData({
    required this.notifications,
    this.links,
    this.meta,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      notifications:
          json['data'] == null
              ? []
              : List<NotificationItem>.from(
                json['data'].map((x) => NotificationItem.fromJson(x)),
              ),
      links: json['links'] == null ? null : Links.fromJson(json['links']),
      meta: json['meta'] == null ? null : Meta.fromJson(json['meta']),
    );
  }
}

class NotificationItem {
  final String id;
  final String title;
  final String body;
  final DateTime? createdAt;
  final DateTime? readAt;
  final Map<String, dynamic>? data;

  NotificationItem({
    required this.id,
    required this.title,
    required this.body,
    this.createdAt,
    this.readAt,
    this.data,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? json['data']?['title'] ?? '',
      body: json['body'] ?? json['data']?['body'] ?? '',
      createdAt:
          json['created_at'] == null
              ? null
              : DateTime.parse(json['created_at']),
      readAt: json['read_at'] == null ? null : DateTime.parse(json['read_at']),
      data: json['data'] is Map<String, dynamic> ? json['data'] : null,
    );
  }
}

class Links {
  final String? first;
  final String? last;
  final String? prev;
  final String? next;

  Links({this.first, this.last, this.prev, this.next});

  factory Links.fromJson(Map<String, dynamic> json) => Links(
    first: json["first"],
    last: json["last"],
    prev: json["prev"],
    next: json["next"],
  );
}

class Meta {
  final int? currentPage;
  final int? from;
  final int? lastPage;
  final int? perPage;
  final int? to;
  final int? total;

  Meta({
    this.currentPage,
    this.from,
    this.lastPage,
    this.perPage,
    this.to,
    this.total,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: json["current_page"],
    from: json["from"],
    lastPage: json["last_page"],
    perPage: json["per_page"],
    to: json["to"],
    total: json["total"],
  );
}
