import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/complaints/data/models/complaint_model.dart';
import 'package:hulul/features/complaints/data/repositories/complaint_repository.dart';
import 'package:injectable/injectable.dart';

enum ViewStatus { initial, loading, success, empty, failure }

class ComplaintsState {
  final ViewStatus status;
  final List<Complaint> complaints;
  final String? errorMessage;

  ComplaintsState({
    this.status = ViewStatus.initial,
    this.complaints = const [],
    this.errorMessage,
  });

  ComplaintsState copyWith({
    ViewStatus? status,
    List<Complaint>? complaints,
    String? errorMessage,
  }) {
    return ComplaintsState(
      status: status ?? this.status,
      complaints: complaints ?? this.complaints,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

@injectable
class ComplaintsCubit extends Cubit<ComplaintsState> {
  final ComplaintRepository _repository;

  ComplaintsCubit(this._repository) : super(ComplaintsState());

  Future<void> fetchComplaints({
    required String token,
    required String langCode,
  }) async {
    emit(state.copyWith(status: ViewStatus.loading));
    final result = await _repository.getComplaints(
      token: token,
      langCode: langCode,
    );
    
    result.fold(
      (failure) => emit(state.copyWith(
        status: ViewStatus.failure,
        errorMessage: failure.message,
      )),
      (complaints) {
        if (complaints.isEmpty) {
          emit(state.copyWith(status: ViewStatus.empty, complaints: []));
        } else {
          emit(state.copyWith(
            status: ViewStatus.success,
            complaints: complaints,
          ));
        }
      },
    );
  }
}
