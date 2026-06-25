part of '../imports/view_imports.dart';

class BookingDetailsScreen extends StatelessWidget {
  const BookingDetailsScreen({super.key, required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: _BookingDetailsBody(booking: booking),
    );
  }
}
