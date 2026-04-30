import 'package:hulul/features/settings/data/models/payment_response.dart';

enum PaymentsStatus {
  initial,
  loading,
  success,
  error,
  loadingPayment,
  paymentSuccess,
  paymentError,
}

extension PaymentsStateX on PaymentsState {
  bool get isLoading => status == PaymentsStatus.loading;
  bool get isInitial => status == PaymentsStatus.initial;
  bool get isSuccess => status == PaymentsStatus.success;
  bool get isError => status == PaymentsStatus.error;
  bool get isLoadingPayment => status == PaymentsStatus.loadingPayment;
  bool get isPaymentSuccess => status == PaymentsStatus.paymentSuccess;
  bool get isPaymentError => status == PaymentsStatus.paymentError;
}

class PaymentsState {
  final PaymentsStatus status;
  final PaymentResponse? payments;
  final String? checkoutUrl;
  final String? errorMessage;

  const PaymentsState({
    this.status = PaymentsStatus.initial,
    this.payments,
    this.checkoutUrl,
    this.errorMessage,
  });

  PaymentsState copyWith({
    PaymentsStatus? status,
    PaymentResponse? payments,
    String? checkoutUrl,
    String? errorMessage,
  }) {
    return PaymentsState(
      status: status ?? this.status,
      payments: payments ?? this.payments,
      checkoutUrl: checkoutUrl ?? this.checkoutUrl,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
