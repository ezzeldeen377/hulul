class ApiConstants {
  static const String baseUrl = "https://portal2.hululksa.com";
  static const String loginEndpoint = "/api/client/login";
  static const String activeEndpoint = "/api/client/send-otp";
  static const String verityEndpoint = "/api/client/verify";
  static const String verityAfterLoginEndpoint = "/api/client/login/verify-otp";
  static const String createPasswordEndpoint = "/api/client/create-password";
  static const String forgetPasswordEndpoint = "/api/client/forget-password";
  static const String profileEndpoint = "/api/client/profile";
  static const String homeEndpoint = "/api/client/home";
  static const String logoutEndpoint = "/api/client/logout";
  static const String updatePasswordEndPoint = "/api/client/update-password";
  static const String updateProfileEndpoint = "/api/client/update-profile";
  static const String servicesEndpoint = "/api/client/task-categories";

  static const String tasksEndpoint = "/api/client/tasks";
  static const String reviewEndPoint = "/api/client/task/review";
  static String trackingTaskEndpoint(int taskId) =>
      "/api/client/task/$taskId/tracking";
  static const String createTaskEndpoint = "/api/client/create-task";
  static const String undertakingsEndPoint = "/api/client/undertakings";
  static const String attachUndertakingSignatureEndpoint =
      "/api/client/attach-undertaking-signature";
  static const String acceptUndertakingEndpoint =
      "/api/client/accept-undertaking";
  static const String rejectUndertakingEndpoint =
      "/api/client/reject-undertaking";
  static const String paymentsEndPoint = "/api/client/payments";
  static const String masterEndPoint = "/api/master";
  static const String unreadCountEndpoint =
      "/api/client/notifications/unread-count";
  static const String notificationsEndpoint = "/api/client/notifications";
  static const String deactivateAccountEndpoint =
      "/api/client/deactivate-account";
  static const String updateFcmTokenEndpoint = "/api/client/update-fcm-token";
  static String payInvoiceEndpoint(int id) => "/api/client/payments/$id/pay";
  static const String offersEndpoint = "/api/client/offers";
  static const String complaintsEndpoint = "/api/client/complaints";
  static const String createComplaintEndpoint = "/api/client/complaint";
  static String complaintDetailsEndpoint(int id) =>
      "/api/client/complaints/$id";
  static String replyToComplaintEndpoint(int id) =>
      "/api/client/complaints/$id/reply";
}
