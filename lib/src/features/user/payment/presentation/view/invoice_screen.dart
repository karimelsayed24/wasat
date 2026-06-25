part of '../imports/view_imports.dart';

class InvoiceScreen extends StatelessWidget {
  const InvoiceScreen({super.key, required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(16.w, 36.h, 16.w, 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const InvoiceSuccessHeader(),
                    28.szH,
                    BookingProviderSummaryCard(booking: booking),
                    14.szH,
                    PaymentInvoiceCard(
                      invoice: booking.invoice,
                      withVisitPrice: true,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(25.w, 12.h, 25.w, 16.h),
              child: InvoiceActions(
                onDownload: () {},
                onBackHome: () {
                  Go.backToInitial();
                  HomeParams.instance.updateNavValue(0);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
