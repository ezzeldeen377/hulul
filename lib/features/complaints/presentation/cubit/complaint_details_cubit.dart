import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/complaints/data/models/complaint_model.dart';
import 'package:hulul/features/complaints/data/repositories/complaint_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:hulul/features/complaints/presentation/cubit/complaints_cubit.dart'; // To reuse enum

class ComplaintDetailsState {
  final ViewStatus status;
  final Complaint? complaint;
  final String? errorMessage;
  final ViewStatus replyStatus;

  ComplaintDetailsState({
    this.status = ViewStatus.initial,
    this.complaint,
    this.errorMessage,
    this.replyStatus = ViewStatus.initial,
  });

  ComplaintDetailsState copyWith({
    ViewStatus? status,
    Complaint? complaint,
    String? errorMessage,
    ViewStatus? replyStatus,
  }) {
    return ComplaintDetailsState(
      status: status ?? this.status,
      complaint: complaint ?? this.complaint,
      errorMessage: errorMessage ?? this.errorMessage,
      replyStatus: replyStatus ?? this.replyStatus,
    );
  }
}

@injectable
class ComplaintDetailsCubit extends Cubit<ComplaintDetailsState> {
  final ComplaintRepository _repository;

  ComplaintDetailsCubit(this._repository) : super(ComplaintDetailsState());

  Future<void> fetchComplaintDetails({
    required int id,
    required String token,
    required String langCode,
  }) async {
    emit(state.copyWith(status: ViewStatus.loading));
    final result = await _repository.getComplaintDetails(
      id: id,
      token: token,
      langCode: langCode,
    );
    
    result.fold(
      (failure) => emit(state.copyWith(
        status: ViewStatus.failure,
        errorMessage: failure.message,
      )),
      (complaint) => emit(state.copyWith(
        status: ViewStatus.success,
        complaint: complaint,
      )),
    );
  }

  Future<void> replyToComplaint({
    required int id,
    required String token,
    required String langCode,
    required String message,
    int? rating,
  }) async {
    emit(state.copyWith(replyStatus: ViewStatus.loading));
    final result = await _repository.replyToComplaint(
      id: id,
      token: token,
      langCode: langCode,
      message: message,
      rating: rating,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        replyStatus: ViewStatus.failure,
        errorMessage: failure.message,
      )),
      (success) async {
        emit(state.copyWith(replyStatus: ViewStatus.success));
        // Refresh details after reply
        await fetchComplaintDetails(
          id: id,
          token: token,
          langCode: langCode,
        );
      },
    );
  }
}
