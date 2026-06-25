import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import 'package:flutter/material.dart';

enum BookingStatus { pending, approvedPendingPayment, current, completed, cancelled }

extension BookingStatusX on BookingStatus {
  bool get isInvoiced => this == BookingStatus.completed || this == BookingStatus.cancelled;
  bool get hasCallToAction => this == BookingStatus.approvedPendingPayment;

  Color get accentColor {
    switch (this) {
      case BookingStatus.pending:
      case BookingStatus.approvedPendingPayment:
      case BookingStatus.current:
        return AppColors.primary700;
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
  });

  static List<BookingEntity> get mockData {
    final sampleInvoice = const BookingInvoice(
      orderNumber: '#1203',
      price: 120,
      vat: 20,
      total: 960,
      visitPrice: 10,
    );
    final base = BookingEntity(
      id: '0',
      providerName: LocaleKeys.myBookingsProviderSample,
      orderNumber: LocaleKeys.bookingDetailsOrderNumberSample,
      date: LocaleKeys.myBookingsBookingDateSample,
      time: LocaleKeys.bookingDetailsTimeSample,
      location: LocaleKeys.bookingDetailsLocationSample,
      notes: LocaleKeys.bookingDetailsNotesSample,
      price: 180,
      duration: LocaleKeys.myBookingsDuration30min,
      status: BookingStatus.pending,
      invoice: sampleInvoice,
    );
    return [
      base.copyWith(id: '1', status: BookingStatus.pending),
      base.copyWith(id: '2', status: BookingStatus.pending),
      base.copyWith(id: '3', status: BookingStatus.approvedPendingPayment),
      base.copyWith(id: '4', status: BookingStatus.current, progressPercent: 25),
      base.copyWith(
        id: '5',
        status: BookingStatus.completed,
        progressPercent: 100,
      ),
      base.copyWith(
        id: '6',
        status: BookingStatus.cancelled,
        cancellationReason: LocaleKeys.bookingStatusCancelledReasonSample,
      ),
    ];
  }

  BookingEntity copyWith({
    String? id,
    BookingStatus? status,
    String? cancellationReason,
    int? progressPercent,
  }) {
    return BookingEntity(
      id: id ?? this.id,
      providerName: providerName,
      orderNumber: orderNumber,
      date: date,
      time: time,
      location: location,
      notes: notes,
      price: price,
      duration: duration,
      status: status ?? this.status,
      invoice: invoice,
      thumbnail: thumbnail,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      progressPercent: progressPercent ?? this.progressPercent,
    );
  }
}
