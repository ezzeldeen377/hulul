import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/settings/data/repository/settings_repository.dart';
import 'package:hulul/features/settings/presentation/cubit/payments/payments_state.dart';
import 'package:injectable/injectable.dart';
@injectable
class PaymentsCubit extends Cubit<PaymentsState> {
  final SettingsRepository repository;

  PaymentsCubit(this.repository) : super(PaymentsState());

  Future<void> getPayments(String token, String langCode) async {
    emit(state.copyWith(status: PaymentsStatus.loading));
    final response = await repository.getPayments(token, langCode);
    response.fold(
      (l) => emit(
        state.copyWith(status: PaymentsStatus.error, errorMessage: l.message),
      ),
      (r) => emit(state.copyWith(status: PaymentsStatus.success, payments: r)),
    );
  }

  Future<void> payInvoice(int paymentId, String token, String langCode) async {
    emit(state.copyWith(status: PaymentsStatus.loadingPayment));
    final response = await repository.payInvoice(token, langCode, paymentId);
    response.fold(
      (l) => emit(
        state.copyWith(
          status: PaymentsStatus.paymentError,
          errorMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(
          status: PaymentsStatus.paymentSuccess,
          checkoutUrl: r.data.checkoutUrl,
        ),
      ),
    );
  }
}
