import 'package:flutter/material.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';

enum BookingStatus {
  pending,
  waitingForOfferApproval,
  reviewingContract,
  approvedPendingPayment,
  current,
  completed,
  cancelled,
}

extension BookingStatusX on BookingStatus {
  bool get isInvoiced =>
      this == BookingStatus.completed || this == BookingStatus.cancelled;
  bool get hasCallToAction => this == BookingStatus.approvedPendingPayment;

  Color get accentColor {
    switch (this) {
      case BookingStatus.pending:
        return AppColors.neutral600;
      case BookingStatus.waitingForOfferApproval:
        return AppColors.warning;
      case BookingStatus.reviewingContract:
        return AppColors.secondary600;
      case BookingStatus.approvedPendingPayment:
        return AppColors.warning;
      case BookingStatus.current:
        return AppColors.primary;
      case BookingStatus.completed:
        return AppColors.success;
      case BookingStatus.cancelled:
        return AppColors.error;
    }
  }

  String get tabKey {
    switch (this) {
      case BookingStatus.pending:
        return LocaleKeys.myBookingsTabNew;
      case BookingStatus.waitingForOfferApproval:
        return LocaleKeys
            .myBookingsTabPendingPayment; // Reusing for now or add new keys
      case BookingStatus.reviewingContract:
        return LocaleKeys.orderDetailsTitle;
      case BookingStatus.approvedPendingPayment:
        return LocaleKeys.myBookingsTabPendingPayment;
      case BookingStatus.current:
        return LocaleKeys.myBookingsTabCurrent;
      case BookingStatus.completed:
      case BookingStatus.cancelled:
        return LocaleKeys.myBookingsTabCompleted;
    }
  }

  /// Localized short label shown on the card status chip.
  String get labelKey {
    switch (this) {
      case BookingStatus.pending:
        return LocaleKeys.myBookingsTabNew;
      case BookingStatus.waitingForOfferApproval:
        return 'بانتظار العرض'; // Should add to LocaleKeys but using literal for speed if not found
      case BookingStatus.reviewingContract:
        return 'مراجعة العقد';
      case BookingStatus.approvedPendingPayment:
        return LocaleKeys.myBookingsTabPendingPayment;
      case BookingStatus.current:
        return LocaleKeys.myBookingsTabCurrent;
      case BookingStatus.completed:
        return LocaleKeys.myBookingsTabCompleted;
      case BookingStatus.cancelled:
        return LocaleKeys.myBookingCancelled;
    }
  }

  /// Soft background tint for the status chip.
  Color get softColor => accentColor.withValues(alpha: 0.12);

  /// Whether the progress bar should be shown for this status.
  bool get showsProgress =>
      this == BookingStatus.current || this == BookingStatus.completed;
}

/// Tabs shown on the orders screen (الكل / جديد / بانتظار السعر / قيد التنفيذ /
/// مكتمل / ملغي). `null` status = "all".
class OrderTab {
  final String labelKey;
  final BookingStatus? status;

  const OrderTab({required this.labelKey, this.status});

  static List<OrderTab> get all => [
    OrderTab(labelKey: LocaleKeys.ordersTabAll),
    OrderTab(
      labelKey: LocaleKeys.myBookingsTabNew,
      status: BookingStatus.pending,
    ),
    const OrderTab(
      labelKey: 'بانتظار العرض',
      status: BookingStatus.waitingForOfferApproval,
    ),
    const OrderTab(
      labelKey: 'مراجعة العقد',
      status: BookingStatus.reviewingContract,
    ),
    OrderTab(
      labelKey: LocaleKeys.myBookingsTabPendingPayment,
      status: BookingStatus.approvedPendingPayment,
    ),
    OrderTab(
      labelKey: LocaleKeys.myBookingsTabCurrent,
      status: BookingStatus.current,
    ),
    OrderTab(
      labelKey: LocaleKeys.myBookingsTabCompleted,
      status: BookingStatus.completed,
    ),
    OrderTab(
      labelKey: LocaleKeys.myBookingCancelled,
      status: BookingStatus.cancelled,
    ),
  ];
}

class BookingInvoice {
  final String orderNumber;
  final int price;
  final int vat;
  final int total;
  final int? visitPrice;

  const BookingInvoice({
    required this.orderNumber,
    required this.price,
    required this.vat,
    required this.total,
    this.visitPrice,
  });
}

/// Lifecycle of one execution phase in the escrow flow.
enum MilestoneStatus {
  upcoming, // not started yet
  awaitingPayment, // client must pay this phase to start it
  inProgress, // provider is working
  awaitingConfirm, // provider marked done, client must confirm
  completed, // confirmed & released
}

extension MilestoneStatusX on MilestoneStatus {
  String get labelKey {
    switch (this) {
      case MilestoneStatus.upcoming:
        return LocaleKeys.milestoneStatusUpcoming;
      case MilestoneStatus.awaitingPayment:
        return LocaleKeys.milestoneStatusAwaitingPayment;
      case MilestoneStatus.inProgress:
        return LocaleKeys.milestoneStatusInProgress;
      case MilestoneStatus.awaitingConfirm:
        return LocaleKeys.milestoneStatusAwaitingConfirm;
      case MilestoneStatus.completed:
        return LocaleKeys.milestoneStatusCompleted;
    }
  }

  Color get color {
    switch (this) {
      case MilestoneStatus.upcoming:
        return AppColors.neutral400;
      case MilestoneStatus.awaitingPayment:
        return AppColors.warning;
      case MilestoneStatus.inProgress:
        return AppColors.primary;
      case MilestoneStatus.awaitingConfirm:
        return AppColors.secondary600;
      case MilestoneStatus.completed:
        return AppColors.success;
    }
  }

  bool get isDone => this == MilestoneStatus.completed;
}

/// One execution phase of an order's price offer.
class OrderMilestone {
  final String title;
  final String description;
  final int price;
  final String startDate;
  final String endDate;
  final MilestoneStatus status;

  /// Terms / conditions the provider set for this phase.
  final String terms;

  const OrderMilestone({
    required this.title,
    required this.description,
    required this.price,
    required this.startDate,
    required this.endDate,
    this.status = MilestoneStatus.upcoming,
    this.terms = '',
  });

  OrderMilestone copyWith({MilestoneStatus? status}) => OrderMilestone(
    title: title,
    description: description,
    price: price,
    startDate: startDate,
    endDate: endDate,
    status: status ?? this.status,
    terms: terms,
  );
}

class BookingEntity {
  final String id;
  final String providerName;
  final String orderNumber;
  final String date;
  final String time;
  final String location;
  final String notes;
  final int price;
  final String duration;
  final String? thumbnail;
  final BookingStatus status;
  final String? cancellationReason;
  final BookingInvoice invoice;

  /// Milestones completion percentage (0–100), drives the card progress bar.
  final int progressPercent;

  /// The requested service + the milestone-based price offer (escrow flow).
  final String serviceTitle;
  final String serviceDescription;
  final List<OrderMilestone> milestones;

  /// Custom terms added by client/provider.
  final List<ContractTerm> additionalTerms;
  final bool signedByClient;
  final bool signedByProvider;

  const BookingEntity({
    required this.id,
    required this.providerName,
    required this.orderNumber,
    required this.date,
    required this.time,
    required this.location,
    required this.notes,
    required this.price,
    required this.duration,
    required this.status,
    required this.invoice,
    this.thumbnail,
    this.cancellationReason,
    this.progressPercent = 0,
    this.serviceTitle = '',
    this.serviceDescription = '',
    this.milestones = const [],
    this.additionalTerms = const [],
    this.signedByClient = false,
    this.signedByProvider = false,
  });

  /// Total number of execution phases in the offer.
  int get totalPhases => milestones.length;

  /// Phases already confirmed & released.
  int get completedPhases => milestones.where((m) => m.status.isDone).length;

  /// 1-based index of the phase currently in focus ("مرحلة X من Y").
  int get currentPhaseNumber {
    final active = milestones.indexWhere(
      (m) =>
          m.status == MilestoneStatus.inProgress ||
          m.status == MilestoneStatus.awaitingConfirm,
    );
    if (active >= 0) return active + 1;
    if (totalPhases == 0) return 0;
    return completedPhases >= totalPhases ? totalPhases : completedPhases + 1;
  }

  static const BookingInvoice _invoice = BookingInvoice(
    orderNumber: '#1042',
    price: 1620,
    vat: 0,
    total: 1800,
  );

  // Realistic freelance/escrow sample orders (API-shaped mock content).
  static List<BookingEntity> get mockData => [
    // قيد التنفيذ — has milestones + progress bar
    const BookingEntity(
      id: '1',
      providerName: 'سارة منصور',
      orderNumber: '#1042',
      date: 'تبدأ ٢٤ يونيو',
      time: '',
      location: '',
      notes: 'تصميم شعار وهوية بصرية متكاملة لمتجر إلكتروني جديد.',
      price: 1800,
      duration: '',
      status: BookingStatus.current,
      invoice: _invoice,
      progressPercent: 40,
      serviceTitle: 'تصميم هوية بصرية كاملة',
      serviceDescription:
          'تصميم شعار وهوية بصرية متكاملة لمتجر إلكتروني جديد، تشمل الألوان والخطوط ودليل الاستخدام.',
      milestones: [
        OrderMilestone(
          title: 'التصميم المبدئي',
          description: '٣ مفاهيم أولية للهوية البصرية',
          price: 450,
          startDate: '٢٤ يونيو',
          endDate: '٢٧ يونيو',
          status: MilestoneStatus.completed,
        ),
        OrderMilestone(
          title: 'التطوير والتنفيذ',
          description: 'تنفيذ المفهوم المختار بالكامل',
          price: 600,
          startDate: '٢٧ يونيو',
          endDate: '١ يوليو',
          status: MilestoneStatus.awaitingConfirm,
        ),
        OrderMilestone(
          title: 'الملفات النهائية',
          description: 'تسليم كل الصيغ والملفات المفتوحة',
          price: 450,
          startDate: '١ يوليو',
          endDate: '٣ يوليو',
          status: MilestoneStatus.upcoming,
        ),
        OrderMilestone(
          title: 'مراجعة وتعديلات',
          description: 'جولتان من التعديلات المجانية',
          price: 300,
          startDate: '٣ يوليو',
          endDate: '٥ يوليو',
          status: MilestoneStatus.upcoming,
        ),
      ],
    ),
    // بانتظار موافقتك — المقدّم بعت عرض سعر بالمراحل، في انتظار قبول العميل
    const BookingEntity(
      id: '2',
      providerName: 'منة خالد',
      orderNumber: '#1043',
      date: 'منذ يومين',
      time: '',
      location: '',
      notes: 'محتاج محتوى تسويقي لخمس صفحات لموقع شركة.',
      price: 850,
      duration: '',
      status: BookingStatus.approvedPendingPayment,
      invoice: _invoice,
      serviceTitle: 'كتابة محتوى موقع إلكتروني',
      serviceDescription:
          'كتابة محتوى تسويقي احترافي لخمس صفحات لموقع شركة ناشئة.',
      milestones: [
        OrderMilestone(
          title: 'البحث والتخطيط',
          description: 'تحليل النشاط وبناء خطة المحتوى والكلمات المفتاحية',
          price: 200,
          startDate: '٢٦ يونيو',
          endDate: '٢٨ يونيو',
        ),
        OrderMilestone(
          title: 'كتابة المحتوى',
          description: 'صياغة محتوى الصفحات الخمس بأسلوب تسويقي',
          price: 500,
          startDate: '٢٨ يونيو',
          endDate: '٣ يوليو',
        ),
        OrderMilestone(
          title: 'المراجعة والتدقيق',
          description: 'مراجعة لغوية ونهائية وتسليم الملفات',
          price: 150,
          startDate: '٣ يوليو',
          endDate: '٥ يوليو',
        ),
      ],
    ),
    // جديد — just requested
    const BookingEntity(
      id: '3',
      providerName: 'أحمد رفعت',
      orderNumber: '#1044',
      date: 'منذ ٥ ساعات',
      time: '',
      location: '',
      notes: 'حملة إعلانية لرمضان على السوشيال ميديا.',
      price: 0,
      duration: '',
      status: BookingStatus.pending,
      serviceTitle: 'حملة إعلانية لرمضان',
      serviceDescription:
          'تصميم وإدارة حملة إعلانية على إنستغرام وتيك توك خلال رمضان.',
      invoice: _invoice,
    ),
    // مكتمل
    const BookingEntity(
      id: '4',
      providerName: 'خالد منتاج',
      orderNumber: '#1039',
      date: 'اكتمل ١٠ يونيو',
      time: '',
      location: '',
      notes: 'تصميم شعار احترافي مع ملفات المصدر.',
      price: 600,
      duration: '',
      status: BookingStatus.completed,
      invoice: _invoice,
      progressPercent: 100,
      serviceTitle: 'تصميم شعار احترافي',
      serviceDescription: 'تصميم شعار احترافي مع كل ملفات المصدر.',
      milestones: [
        OrderMilestone(
          title: 'المفاهيم',
          description: '٣ مفاهيم للشعار',
          price: 300,
          startDate: '١ يونيو',
          endDate: '٤ يونيو',
          status: MilestoneStatus.completed,
        ),
        OrderMilestone(
          title: 'التسليم النهائي',
          description: 'الملفات بكل الصيغ',
          price: 300,
          startDate: '٤ يونيو',
          endDate: '١٠ يونيو',
          status: MilestoneStatus.completed,
        ),
      ],
    ),
    // ملغي
    const BookingEntity(
      id: '5',
      providerName: 'محمد علي',
      orderNumber: '#1031',
      date: 'أُلغي ٥ يونيو',
      time: '',
      location: '',
      notes: 'تطوير متجر إلكتروني متكامل.',
      price: 2500,
      duration: '',
      status: BookingStatus.cancelled,
      invoice: _invoice,
      serviceTitle: 'تطوير متجر إلكتروني',
      serviceDescription: 'تطوير متجر إلكتروني متكامل بلوحة تحكم.',
      cancellationReason: 'تم الإلغاء قبل بدء التنفيذ واسترداد المبلغ.',
    ),
  ];

  BookingEntity copyWith({
    String? id,
    BookingStatus? status,
    String? cancellationReason,
    int? progressPercent,
    List<OrderMilestone>? milestones,
    List<ContractTerm>? additionalTerms,
    bool? signedByClient,
    bool? signedByProvider,
    int? price,
  }) {
    return BookingEntity(
      id: id ?? this.id,
      providerName: providerName,
      orderNumber: orderNumber,
      date: date,
      time: time,
      location: location,
      notes: notes,
      price: price ?? this.price,
      duration: duration,
      status: status ?? this.status,
      invoice: invoice,
      thumbnail: thumbnail,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      progressPercent: progressPercent ?? this.progressPercent,
      serviceTitle: serviceTitle,
      serviceDescription: serviceDescription,
      milestones: milestones ?? this.milestones,
      additionalTerms: additionalTerms ?? this.additionalTerms,
      signedByClient: signedByClient ?? this.signedByClient,
      signedByProvider: signedByProvider ?? this.signedByProvider,
    );
  }
}

enum TermStatus { pending, accepted, rejected }

class ContractTerm {
  final String content;
  final String addedBy; // 'client' or 'provider'
  final TermStatus status;

  const ContractTerm({
    required this.content,
    required this.addedBy,
    this.status = TermStatus.pending,
  });

  ContractTerm copyWith({TermStatus? status}) => ContractTerm(
    content: content,
    addedBy: addedBy,
    status: status ?? this.status,
  );
}
