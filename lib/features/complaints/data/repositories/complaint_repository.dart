import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/features/complaints/data/datasources/complaint_remote_data_source.dart';
import 'package:hulul/features/complaints/data/models/complaint_model.dart';
import 'package:injectable/injectable.dart';

abstract class ComplaintRepository {
  Future<Either<AppException, List<Complaint>>> getComplaints({
    required String token,
    required String langCode,
  });
  Future<Either<AppException, Complaint>> createComplaint({
    required String token,
    required String langCode,
    required String subject,
    required String description,
    File? attachment,
  });
  Future<Either<AppException, Complaint>> getComplaintDetails({
    required int id,
    required String token,
    required String langCode,
  });
  Future<Either<AppException, bool>> replyToComplaint({
    required int id,
    required String token,
    required String langCode,
    required String message,
    int? rating,
  });
}

@Injectable(as: ComplaintRepository)
class ComplaintRepositoryImpl extends ComplaintRepository {
  final ComplaintRemoteDataSource dataSource;

  ComplaintRepositoryImpl({required this.dataSource});

  @override
  Future<Either<AppException, List<Complaint>>> getComplaints({
    required String token,
    required String langCode,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getComplaints(
        token: token,
        langCode: langCode,
      );
      if (response['success'] == true) {
        return (response['data'] as List)
            .map((e) => Complaint.fromJson(e))
            .toList();
      }
      throw AppException(response['message'] ?? 'Failed to fetch complaints');
    });
  }

  @override
  Future<Either<AppException, Complaint>> createComplaint({
    required String token,
    required String langCode,
    required String subject,
    required String description,
    File? attachment,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.createComplaint(
        token: token,
        langCode: langCode,
        subject: subject,
        description: description,
        attachment: attachment,
      );
      if (response['success'] == true) {
        return Complaint.fromJson(response['data']);
      }
      throw AppException(response['message'] ?? 'Failed to create complaint');
    });
  }

  @override
  Future<Either<AppException, Complaint>> getComplaintDetails({
    required int id,
    required String token,
    required String langCode,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getComplaintDetails(
        id: id,
        token: token,
        langCode: langCode,
      );
      if (response['success'] == true) {
        return Complaint.fromJson(response['data']);
      }
      throw AppException(response['message'] ?? 'Failed to fetch complaint details');
    });
  }

  @override
  Future<Either<AppException, bool>> replyToComplaint({
    required int id,
    required String token,
    required String langCode,
    required String message,
    int? rating,
  }) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.replyToComplaint(
        id: id,
        token: token,
        langCode: langCode,
        message: message,
        rating: rating,
      );
      if (response['success'] == true) {
        return true;
      }
      throw AppException(response['message'] ?? 'Failed to send reply');
    });
  }
}
