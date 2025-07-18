import 'package:hulul/features/settings/data/models/payment_response.dart';

enum PaymentsStatus {
  initial,
  loading,
  success,
  error,
}
extension PaymentsStateX on PaymentsState {
  bool get isLoading => status == PaymentsStatus.loading;
  bool get isInitial => status == PaymentsStatus.initial;
  bool get isSuccess => status == PaymentsStatus.success;
  bool get isError => status == PaymentsStatus.error;
}
class PaymentsState {
  final PaymentsStatus status;
  final PaymentResponse? payments;
  final String? errorMessage;

  const PaymentsState({
    this.status = PaymentsStatus.initial,
    this.payments,
    this.errorMessage,
  });

  PaymentsState copyWith({
    PaymentsStatus? status,
   PaymentResponse? payments,
    String? errorMessage,
  }) {
    return PaymentsState(
      status: status ?? this.status,
      payments: payments??this.payments,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
