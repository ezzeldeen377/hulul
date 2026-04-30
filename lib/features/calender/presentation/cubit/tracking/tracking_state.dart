part of 'tracking_cubit.dart';

enum TrackingStatus { initial, loading, success, failure }

class TrackingState {
  final TrackingStatus status;
  final TrackingResponse? trackingResponse;
  final String? errorMessage;

  const TrackingState({
    this.status = TrackingStatus.initial,
    this.trackingResponse,
    this.errorMessage,
  });

  bool get isInitial => status == TrackingStatus.initial;
  bool get isLoading => status == TrackingStatus.loading;
  bool get isSuccess => status == TrackingStatus.success;
  bool get isFailure => status == TrackingStatus.failure;

  TrackingState copyWith({
    TrackingStatus? status,
    TrackingResponse? trackingResponse,
    String? errorMessage,
  }) {
    return TrackingState(
      status: status ?? this.status,
      trackingResponse: trackingResponse ?? this.trackingResponse,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
