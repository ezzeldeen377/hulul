import 'package:hulul/features/main/data/models/offer_model.dart';

enum ViewStatus {
  initial,
  loading,
  success,
  empty,
  failure,
}

class OfferState {
  final ViewStatus status;
  final List<OfferModel> offers;
  final String? errorMessage;
  final int currentIndex;

  const OfferState({
    this.status = ViewStatus.initial,
    this.offers = const [],
    this.errorMessage,
    this.currentIndex = 0,
  });

  OfferState copyWith({
    ViewStatus? status,
    List<OfferModel>? offers,
    String? errorMessage,
    int? currentIndex,
  }) {
    return OfferState(
      status: status ?? this.status,
      offers: offers ?? this.offers,
      errorMessage: errorMessage ?? this.errorMessage,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}
