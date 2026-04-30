import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/main/data/repositories/offer_repository.dart';
import 'package:hulul/features/main/presentation/bloc/offer/offer_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class OfferCubit extends Cubit<OfferState> {
  final OfferRepository offerRepository;

  OfferCubit({required this.offerRepository}) : super(const OfferState());

  Future<void> getOffers(String langCode) async {
    emit(state.copyWith(status: ViewStatus.loading));
    final result = await offerRepository.getOffers(langCode);
    result.fold(
      (failure) => emit(state.copyWith(
        status: ViewStatus.failure,
        errorMessage: failure.message,
      )),
      (response) {
        if (response.data.isEmpty) {
          emit(state.copyWith(status: ViewStatus.empty, offers: []));
        } else {
          emit(state.copyWith(status: ViewStatus.success, offers: response.data));
        }
      },
    );
  }

  void updateIndex(int index) {
    emit(state.copyWith(currentIndex: index));
  }
}
