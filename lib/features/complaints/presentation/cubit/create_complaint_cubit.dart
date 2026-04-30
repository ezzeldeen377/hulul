import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/complaints/data/repositories/complaint_repository.dart';
import 'package:hulul/features/complaints/presentation/cubit/complaints_cubit.dart'; // To reuse enum
import 'package:injectable/injectable.dart';

class CreateComplaintState {
  final ViewStatus status;
  final String? errorMessage;
  final File? attachment;

  CreateComplaintState({
    this.status = ViewStatus.initial,
    this.errorMessage,
    this.attachment,
  });

  CreateComplaintState copyWith({
    ViewStatus? status,
    String? errorMessage,
    File? attachment,
  }) {
    return CreateComplaintState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      attachment: attachment ?? this.attachment,
    );
  }
}

@injectable
class CreateComplaintCubit extends Cubit<CreateComplaintState> {
  final ComplaintRepository _repository;

  CreateComplaintCubit(this._repository) : super(CreateComplaintState());

  void setAttachment(File file) {
    emit(state.copyWith(attachment: file));
  }

  Future<void> submitComplaint({
    required String token,
    required String langCode,
    required String subject,
    required String description,
  }) async {
    emit(state.copyWith(status: ViewStatus.loading));
    final result = await _repository.createComplaint(
      token: token,
      langCode: langCode,
      subject: subject,
      description: description,
      attachment: state.attachment,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: ViewStatus.failure,
        errorMessage: failure.message,
      )),
      (complaint) => emit(state.copyWith(status: ViewStatus.success)),
    );
  }
}
