import '../../../../config/language/locale_keys.g.dart';

enum ComplainStatus { newComplaint, processed }

class ComplainEntity {
  final String number;
  final String description;
  final String date;
  final ComplainStatus status;
  final String? adminReply;

  const ComplainEntity({
    required this.number,
    required this.description,
    required this.date,
    required this.status,
    this.adminReply,
  });

  static List<ComplainEntity> get mockData => [
        ComplainEntity(
          number: LocaleKeys.complaintsNumberFormat,
          description: LocaleKeys.complaintsSampleProblem1,
          date: LocaleKeys.complaintsSampleDate,
          status: ComplainStatus.newComplaint,
        ),
        ComplainEntity(
          number: LocaleKeys.complaintsNumberFormat,
          description: LocaleKeys.complaintsSampleProblem2,
          date: LocaleKeys.complaintsSampleDate,
          status: ComplainStatus.processed,
          adminReply: LocaleKeys.complaintsSampleAdminReply,
        ),
        ComplainEntity(
          number: LocaleKeys.complaintsNumberFormat,
          description: LocaleKeys.complaintsSampleProblem2,
          date: LocaleKeys.complaintsSampleDate,
          status: ComplainStatus.processed,
          adminReply: LocaleKeys.complaintsSampleAdminReply,
        ),
        ComplainEntity(
          number: LocaleKeys.complaintsNumberFormat,
          description: LocaleKeys.complaintsSampleProblem1,
          date: LocaleKeys.complaintsSampleDate,
          status: ComplainStatus.newComplaint,
        ),
      ];
}
