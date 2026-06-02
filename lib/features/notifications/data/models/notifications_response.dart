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
  final String? type;
  final String title;
  final String? message;
  final String body;
  final String? color;
  final String? priority;
  final String? url;
  final String? actionUrl;
  final DateTime? createdAt;
  final String? createdAtHuman;
  final DateTime? readAt;
  final Map<String, dynamic>? data;

  NotificationItem({
    required this.id,
    this.type,
    required this.title,
    this.message,
    required this.body,
    this.color,
    this.priority,
    this.url,
    this.actionUrl,
    this.createdAt,
    this.createdAtHuman,
    this.readAt,
    this.data,
  });

  NotificationDataType get dataType {
    final typeStr = data?['type']?.toString().toLowerCase();
    if (typeStr == 'task') return NotificationDataType.task;
    if (typeStr == 'complaint') return NotificationDataType.complaint;
    return NotificationDataType.unknown;
  }

  int? get dataId {
    final idVal = data?['id'];
    if (idVal == null) return null;
    if (idVal is int) return idVal;
    return int.tryParse(idVal.toString());
  }

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['id']?.toString() ?? '',
      type: json['type'],
      title: json['title'] ?? json['data']?['title'] ?? '',
      message: json['message'] ?? json['data']?['message'],
      body: json['body'] ?? json['message'] ?? json['data']?['body'] ?? '',
      color: json['color'],
      priority: json['priority'],
      url: json['url'],
      actionUrl: json['action_url'],
      createdAt:
          json['created_at'] == null
              ? null
              : DateTime.tryParse(json['created_at']),
      createdAtHuman: json['created_at_human'],
      readAt: json['read_at'] == null ? null : DateTime.tryParse(json['read_at']),
      data: json['data'] is Map<String, dynamic> ? json['data'] : null,
    );
  }
}

enum NotificationDataType {
  task,
  complaint,
  unknown,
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
