part of '../imports/view_imports.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key, required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 0),
              child: InnerAppBar(
                title: LocaleKeys.paymentScreenTitle,
                showNotification: false,
                onBack: () => Go.back(),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const PaymentWarningBanner(),
                    14.szH,
                    BookingProviderSummaryCard(booking: booking),
                    14.szH,
                    PaymentAmountCard(invoice: booking.invoice),
                    14.szH,
                    PaymentInvoiceCard(
                      invoice: booking.invoice,
                      withVisitPrice: false,
                    ),
                    14.szH,
                    const PaymentMethodSection(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(25.w, 12.h, 25.w, 16.h),
              child: PaymentPayButton(
                onTap: () => Go.off(InvoiceScreen(booking: booking)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
