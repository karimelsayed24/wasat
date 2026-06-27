import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/scaffolds/default_scaffold.dart';
import '../../../home_tabs/my_booking_tab/entity/booking_entity.dart';
import '../../../home_tabs/my_booking_tab/entity/orders_store.dart';
import 'escrow_payment_screen.dart';

/// Screen the CLIENT sees when a provider sends a milestone price offer.
/// They can accept & pay the deposit, or reject the offer.
class PriceOfferScreen extends StatelessWidget {
  final BookingEntity booking;

  const PriceOfferScreen({super.key, required this.booking});

  int get _total => booking.milestones.fold(0, (s, m) => s + m.price);
  int get _deposit => (_total * 0.1).round();

  Future<void> _accept() async {
    final paid = await Go.to<bool>(
      EscrowPaymentScreen(
        amount: _deposit,
        label: LocaleKeys.orderDepositLabel,
      ),
    );
    if (paid == true) {
      OrdersStore.instance.acceptOffer(booking.id);
      Go.back();
    }
  }

  void _reject() {
    OrdersStore.instance.cancelOrder(booking.id);
    Go.back();
  }

  @override
  Widget build(BuildContext context) {
    final milestones = booking.milestones;
    return DefaultScaffold(
      title: LocaleKeys.priceOfferTitle,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: AppPadding.pW16,
                vertical: AppPadding.pH16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ProviderHeaderCard(providerName: booking.providerName),
                  16.szH,
                  Text(
                    LocaleKeys.orderExecutionPhases,
                    style: context.textStyle.s16.bold.setMainTextColor,
                  ),
                  12.szH,
                  for (var i = 0; i < milestones.length; i++) ...[
                    _MilestoneCard(milestone: milestones[i], index: i + 1),
                    if (i != milestones.length - 1) 12.szH,
                  ],
                  16.szH,
                  _TotalsCard(
                    total: _total,
                    deposit: _deposit,
                    remaining: _total - _deposit,
                  ),
                  16.szH,
                  const _EscrowNote(),
                ],
              ),
            ),
          ),
          _BottomBar(onAccept: _accept, onReject: _reject),
        ],
      ),
    );
  }
}

// ── Reusable card surface (white + radius + border + shadow) ──
class _CardSurface extends StatelessWidget {
  final Widget child;

  const _CardSurface({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(AppPadding.pH16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: child,
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final Color background;
  final Color textColor;

  const _Pill({
    required this.text,
    required this.background,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppPadding.pW10,
        vertical: AppPadding.pH4,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppCircular.r20),
      ),
      child: Text(
        text,
        style: context.textStyle.s11.semiBold.setColor(textColor),
      ),
    );
  }
}

class _ProviderHeaderCard extends StatelessWidget {
  final String? providerName;

  const _ProviderHeaderCard({this.providerName});

  @override
  Widget build(BuildContext context) {
    final name = (providerName == null || providerName!.isEmpty)
        ? 'سارة منصور'
        : providerName!;
    final initial = name.characters.first;

    return _CardSurface(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: AppColors.main,
              borderRadius: BorderRadius.circular(AppCircular.r16),
            ),
            child: Center(
              child: Text(
                initial,
                style: context.textStyle.s20.bold.setWhiteColor,
              ),
            ),
          ),
          12.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: context.textStyle.s16.bold.setMainTextColor,
                ),
                4.szH,
                Text(
                  LocaleKeys.priceOfferSubtitle,
                  style: context.textStyle.s12.regular
                      .setColor(AppColors.neutral400),
                ),
              ],
            ),
          ),
          8.szW,
          _Pill(
            text: LocaleKeys.offerNewBadge,
            background: AppColors.greyLightActive,
            textColor: AppColors.neutral700,
          ),
        ],
      ),
    );
  }
}

class _MilestoneCard extends StatelessWidget {
  final OrderMilestone milestone;
  final int index;

  const _MilestoneCard({
    required this.milestone,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return _CardSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '${milestone.price} ${LocaleKeys.walletCurrency}',
                style: context.textStyle.s16.bold.setMainTextColor,
              ),
              const Spacer(),
              _Pill(
                text: '${LocaleKeys.offerMilestone} $index',
                background: AppColors.primary.withValues(alpha: 0.12),
                textColor: AppColors.primary700,
              ),
            ],
          ),
          12.szH,
          Text(
            milestone.title,
            style: context.textStyle.s14.bold.setMainTextColor,
          ),
          4.szH,
          Text(
            milestone.description,
            style:
                context.textStyle.s12.regular.setColor(AppColors.neutral400),
          ),
          12.szH,
          Divider(height: 1.h, thickness: 1, color: AppColors.border),
          12.szH,
          _MetaItem(
            icon: Icons.calendar_today_rounded,
            text: '${milestone.startDate} – ${milestone.endDate}',
          ),
        ],
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MetaItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16.r, color: AppColors.neutral400),
        6.szW,
        Text(
          text,
          style: context.textStyle.s12.regular.setColor(AppColors.neutral600),
        ),
      ],
    );
  }
}

class _TotalsCard extends StatelessWidget {
  final int total;
  final int deposit;
  final int remaining;

  const _TotalsCard({
    required this.total,
    required this.deposit,
    required this.remaining,
  });

  @override
  Widget build(BuildContext context) {
    return _CardSurface(
      child: Column(
        children: [
          _TotalRow(
            label: LocaleKeys.orderTotalProject,
            value: '$total ${LocaleKeys.walletCurrency}',
          ),
          10.szH,
          _TotalRow(
            label: LocaleKeys.orderDepositLabel,
            value: '$deposit ${LocaleKeys.walletCurrency}',
            valueColor: AppColors.primary,
          ),
          10.szH,
          _TotalRow(
            label: LocaleKeys.orderRemainingPhases,
            value: '$remaining ${LocaleKeys.walletCurrency}',
          ),
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _TotalRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.textStyle.s13.regular.setColor(AppColors.neutral600),
        ),
        Text(
          value,
          style: context.textStyle.s14.bold
              .setColor(valueColor ?? AppColors.main),
        ),
      ],
    );
  }
}

class _EscrowNote extends StatelessWidget {
  const _EscrowNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(AppPadding.pH16),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.primary100),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.verified_user_rounded,
            size: 20.r,
            color: AppColors.primary,
          ),
          10.szW,
          Expanded(
            child: Text(
              LocaleKeys.offerPayNote,
              style: context.textStyle.s12.regular
                  .setColor(AppColors.primary700)
                  .setHeight(1.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final Future<void> Function() onAccept;
  final VoidCallback onReject;

  const _BottomBar({required this.onAccept, required this.onReject});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [AppColors.containerShadow],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: AppPadding.pW16,
            vertical: AppPadding.pH12,
          ),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: LoadingButton(
                  title: LocaleKeys.orderAcceptPay,
                  color: AppColors.primary,
                  borderRadius: AppCircular.r16,
                  height: 52.h,
                  onTap: onAccept,
                ),
              ),
              10.szW,
              Expanded(
                flex: 1,
                child: GestureDetector(
                  onTap: onReject,
                  child: Container(
                    height: 52.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(AppCircular.r16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(
                      LocaleKeys.orderRejectShort,
                      style:
                          context.textStyle.s14.semiBold.setColor(AppColors.main),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
