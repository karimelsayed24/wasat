part of '../imports/view_imports.dart';

class BookingDetailsScreen extends StatelessWidget {
  const BookingDetailsScreen({super.key, required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    context.locale;
    // Live order from the store so milestone confirm/pay updates instantly.
    return ValueListenableBuilder<List<BookingEntity>>(
      valueListenable: OrdersStore.instance.orders,
      builder: (context, orders, _) {
        final order = orders.firstWhere(
          (o) => o.id == booking.id,
          orElse: () => booking,
        );
        final title = order.status == BookingStatus.current
            ? LocaleKeys.orderTrackingTitle
            : LocaleKeys.orderDetailsTitle;
        return DefaultScaffold(
          title: title,
          onTap: () => Go.back(),
          body: _BookingDetailsBody(booking: order),
        );
      },
    );
  }
}
