import '../../../../config/language/locale_keys.g.dart';

class InquiryReplyEntity {
  final String userName;
  final String text;
  final String? avatar;

  const InquiryReplyEntity({
    required this.userName,
    required this.text,
    this.avatar,
  });
}

class InquiryEntity {
  final int number;
  final String userName;
  final String date;
  final String time;
  final String question;
  final List<InquiryReplyEntity> replies;

  const InquiryEntity({
    required this.number,
    required this.userName,
    required this.date,
    required this.time,
    required this.question,
    this.replies = const [],
  });

  int get repliesCount => replies.length;

  static List<InquiryEntity> get mockData {
    final sampleReplies = [
      InquiryReplyEntity(
        userName: LocaleKeys.inquiryReplyUserSample,
        text: LocaleKeys.inquiryReplyTextSample,
      ),
      InquiryReplyEntity(
        userName: LocaleKeys.inquiryReplyUserSample,
        text: LocaleKeys.inquiryReplyTextSample,
      ),
      InquiryReplyEntity(
        userName: LocaleKeys.inquiryReplyUserSample,
        text: LocaleKeys.inquiryReplyTextSample,
      ),
    ];

    return [
      InquiryEntity(
        number: 1,
        userName: LocaleKeys.faqUserAhmedSample,
        date: LocaleKeys.faqDateSample,
        time: '10:30 ${LocaleKeys.timePeriodAm}',
        question: LocaleKeys.faqQuestionSample,
        replies: sampleReplies,
      ),
      InquiryEntity(
        number: 2,
        userName: LocaleKeys.faqUserAhmedSample,
        date: LocaleKeys.faqDateSample,
        time: '10:30 ${LocaleKeys.timePeriodAm}',
        question: LocaleKeys.faqQuestionSample,
        replies: sampleReplies,
      ),
      InquiryEntity(
        number: 3,
        userName: LocaleKeys.faqUserAhmedSample,
        date: LocaleKeys.faqDateSample,
        time: '10:30 ${LocaleKeys.timePeriodAm}',
        question: LocaleKeys.faqQuestionSample,
        replies: sampleReplies,
      ),
    ];
  }
}
