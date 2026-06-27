import 'package:flutter/foundation.dart';

import 'booking_entity.dart';

/// In-memory orders store (UI-only escrow cycle). Drives the order list,
/// the price-offer accept/reject, and per-milestone confirm & pay so the
/// full flow is interactive on device without a backend.
class OrdersStore {
  OrdersStore._();
  static final OrdersStore instance = OrdersStore._();

  final ValueNotifier<List<BookingEntity>> orders =
      ValueNotifier<List<BookingEntity>>(BookingEntity.mockData);

  BookingEntity byId(String id) => orders.value.firstWhere((o) => o.id == id);

  void _update(String id, BookingEntity Function(BookingEntity) transform) {
    orders.value = [
      for (final o in orders.value) o.id == id ? transform(o) : o,
    ];
  }

  void addContractTerm(String id, String content, String addedBy) {
    _update(
      id,
      (o) => o.copyWith(
        additionalTerms: [
          ...o.additionalTerms,
          ContractTerm(content: content, addedBy: addedBy),
        ],
      ),
    );
  }

  void updateTermStatus(String id, ContractTerm term, TermStatus status) {
    _update(id, (o) {
      final terms = [
        for (final t in o.additionalTerms)
          t == term ? t.copyWith(status: status) : t,
      ];
      return o.copyWith(additionalTerms: terms);
    });
  }

  int _progressOf(List<OrderMilestone> milestones) {
    if (milestones.isEmpty) return 0;
    final done = milestones.where((m) => m.status.isDone).length;
    return ((done / milestones.length) * 100).round();
  }

  /// Client accepted the offer → moving to contract review.
  void approveOffer(String id) {
    _update(id, (o) => o.copyWith(status: BookingStatus.reviewingContract));
  }

  /// Both signed the contract → moving to payment.
  /// Sign the contract. If both sign, move to payment.
  void signContract(String id, {required bool isProvider}) {
    _update(id, (o) {
      final signedByClient = !isProvider ? true : o.signedByClient;
      final signedByProvider = isProvider ? true : o.signedByProvider;
      final bothSigned = signedByClient && signedByProvider;

      return o.copyWith(
        signedByClient: signedByClient,
        signedByProvider: signedByProvider,
        status: bothSigned ? BookingStatus.approvedPendingPayment : o.status,
      );
    });
  }

  /// Client paid the deposit → work starts.
  /// The first phase becomes "awaiting your confirmation".
  void acceptOfferAndPay(String id) {
    _update(id, (o) {
      final updated = <OrderMilestone>[
        for (var i = 0; i < o.milestones.length; i++)
          o.milestones[i].copyWith(
            status: i == 0
                ? MilestoneStatus.awaitingConfirm
                : MilestoneStatus.upcoming,
          ),
      ];
      return o.copyWith(
        status: BookingStatus.current,
        milestones: updated,
        progressPercent: _progressOf(updated),
      );
    });
  }

  /// Client confirmed receipt of the current phase and paid it → it is
  /// released; the next phase (if any) starts; otherwise the order completes.
  void payCurrentMilestone(String id) {
    _update(id, (o) {
      final list = [...o.milestones];
      final idx = list.indexWhere(
        (m) => m.status == MilestoneStatus.awaitingConfirm,
      );
      if (idx < 0) return o;
      list[idx] = list[idx].copyWith(status: MilestoneStatus.completed);
      if (idx + 1 < list.length) {
        list[idx + 1] = list[idx + 1].copyWith(
          status: MilestoneStatus.awaitingConfirm,
        );
      }
      final allDone = list.every((m) => m.status.isDone);
      return o.copyWith(
        milestones: list,
        progressPercent: _progressOf(list),
        status: allDone ? BookingStatus.completed : BookingStatus.current,
      );
    });
  }

  /// Client rejected the offer / cancelled → refunded & cancelled.
  void cancelOrder(String id) {
    _update(id, (o) => o.copyWith(status: BookingStatus.cancelled));
  }

  /// Provider sent a milestone price offer for a new request → the order
  /// moves to "awaiting the client's approval".
  void sendOffer(String id, List<OrderMilestone> milestones) {
    final total = milestones.fold(0, (s, m) => s + m.price);
    _update(
      id,
      (o) => o.copyWith(
        status: BookingStatus.waitingForOfferApproval,
        milestones: milestones,
        progressPercent: 0,
        price: total,
      ),
    );
  }

  /// A contract was created & sent to the client → a new order awaiting the
  /// client's approval (appears under "بانتظار موافقتك"). Accepting it later
  /// moves it to "قيد التنفيذ".
  void addContract({
    required String serviceTitle,
    required String providerName,
    required List<OrderMilestone> milestones,
  }) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final total = milestones.fold(0, (s, m) => s + m.price);
    final order = BookingEntity(
      id: id,
      providerName: providerName,
      orderNumber: '#${id.substring(id.length - 4)}',
      date: 'الآن',
      time: '',
      location: '',
      notes: '',
      price: total,
      duration: '',
      status: BookingStatus.approvedPendingPayment,
      invoice: BookingInvoice(
        orderNumber: '#${id.substring(id.length - 4)}',
        price: total,
        vat: 0,
        total: total,
      ),
      serviceTitle: serviceTitle,
      serviceDescription: '',
      milestones: milestones,
    );
    orders.value = [order, ...orders.value];
  }
}
