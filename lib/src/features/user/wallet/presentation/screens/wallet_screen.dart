import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/scaffolds/default_scaffold.dart';

/// Simple data holder for a wallet transaction row (static sample data).
class _WalletTransaction {
  final String title;
  final String subtitle;
  final double amount; // positive = incoming, negative = outgoing

  const _WalletTransaction({
    required this.title,
    required this.subtitle,
    required this.amount,
  });

  bool get isIncoming => amount >= 0;
}

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  static final List<_WalletTransaction> _transactions = [
    _WalletTransaction(
      title: LocaleKeys.txnProjectPayment,
      subtitle: 'هوية بصرية • سارة منصور • ٢٤ يونيو',
      amount: -180,
    ),
    _WalletTransaction(
      title: LocaleKeys.txnRefund,
      subtitle: 'إلغاء مشروع • يوسف عماد • ٢ يونيو',
      amount: 600,
    ),
    _WalletTransaction(
      title: LocaleKeys.txnPhasePayment,
      subtitle: 'صفحة هبوط • ليلى سمير • ٢٨ مايو',
      amount: -750,
    ),
    _WalletTransaction(
      title: LocaleKeys.txnAddBalance,
      subtitle: 'فيزا ****4242 • ٢٠ مايو',
      amount: 2000,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultScaffold(
      title: LocaleKeys.walletMyWallet,
      body: ListView(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: AppPadding.pW16,
          vertical: AppPadding.pH16,
        ),
        children: [
          const _BalanceCard(availableBalance: 2470, heldBalance: 930),
          16.szH,
          LoadingButton.withWidget(
            color: AppColors.primary,
            borderRadius: AppCircular.r16,
            onTap: () async {},
            titleAsWidget: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.add_rounded,
                  color: AppColors.white,
                  size: 20,
                ),
                6.szW,
                Text(
                  LocaleKeys.walletAddBalance,
                  style: context.textStyle.s14.semiBold.setWhiteColor,
                ),
              ],
            ),
          ),
          24.szH,
          _TransactionsSection(transactions: _transactions),
        ],
      ),
    );
  }
}

/// Premium gradient balance card showing the available balance and the
/// secondary escrow / held balance figure.
class _BalanceCard extends StatelessWidget {
  final double availableBalance;
  final double heldBalance;

  const _BalanceCard({
    required this.availableBalance,
    required this.heldBalance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.all(AppPadding.pH20),
      decoration: BoxDecoration(
        gradient: AppColors.gradient,
        borderRadius: BorderRadius.circular(AppCircular.r20),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocaleKeys.walletAvailableBalance,
            style: context.textStyle.s13.medium.setWhiteColor,
          ),
          8.szH,
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                _formatAmount(availableBalance),
                style: context.textStyle.s32.bold.setWhiteColor,
              ),
              6.szW,
              Padding(
                padding: EdgeInsetsDirectional.only(bottom: AppPadding.pH4),
                child: Text(
                  LocaleKeys.walletCurrency,
                  style: context.textStyle.s14.medium.setWhiteColor,
                ),
              ),
            ],
          ),
          16.szH,
          _HeldBalancePill(heldBalance: heldBalance),
        ],
      ),
    );
  }
}

/// Translucent pill inside the balance card showing the escrow / held figure.
class _HeldBalancePill extends StatelessWidget {
  final double heldBalance;

  const _HeldBalancePill({required this.heldBalance});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppPadding.pW12,
        vertical: AppPadding.pH8,
      ),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(AppCircular.r12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Center(
            child: Icon(
              Icons.verified_user_rounded,
              color: AppColors.white,
              size: 18,
            ),
          ),
          8.szW,
          Text(
            '${LocaleKeys.walletHeldIn} : ${_formatAmount(heldBalance)} ${LocaleKeys.walletCurrency}',
            style: context.textStyle.s13.medium.setWhiteColor,
          ),
        ],
      ),
    );
  }
}

/// Transactions header + list (or empty state when there are none).
class _TransactionsSection extends StatelessWidget {
  final List<_WalletTransaction> transactions;

  const _TransactionsSection({required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.walletTransactions,
          style: context.textStyle.s16.bold.setMainTextColor,
        ),
        12.szH,
        if (transactions.isEmpty)
          const _EmptyTransactions()
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: transactions.length,
            separatorBuilder: (_, _) => 10.szH,
            itemBuilder: (_, index) =>
                _TransactionRow(transaction: transactions[index]),
          ),
      ],
    );
  }
}

class _TransactionRow extends StatelessWidget {
  final _WalletTransaction transaction;

  const _TransactionRow({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final bool isIncoming = transaction.isIncoming;
    final Color amountColor = isIncoming ? AppColors.success : AppColors.error;
    final String sign = isIncoming ? '+' : '-';

    return Container(
      padding: EdgeInsetsDirectional.all(AppPadding.pH12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  maxLines: 1,
                  style:
                      context.textStyle.s14.semiBold.setMainTextColor.ellipsis,
                ),
                2.szH,
                Text(
                  transaction.subtitle,
                  maxLines: 1,
                  style: context.textStyle.s12.regular
                      .setColor(AppColors.neutral400)
                      .ellipsis,
                ),
              ],
            ),
          ),
          8.szW,
          Text(
            '$sign${_formatAmount(transaction.amount.abs())} ${LocaleKeys.walletCurrency}',
            style: context.textStyle.s14.bold.setColor(amountColor),
          ),
          12.szW,
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColors.neutral50,
              borderRadius: BorderRadius.circular(AppCircular.r12),
            ),
            child: Center(
              child: Icon(
                isIncoming
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                color: amountColor,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Empty-state widget (defined, not shown with the sample data).
class _EmptyTransactions extends StatelessWidget {
  const _EmptyTransactions();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppPadding.pW16,
        vertical: AppPadding.pH35,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Column(
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(AppCircular.r20),
            ),
            child: const Center(
              child: Icon(
                Icons.receipt_long_rounded,
                color: AppColors.primary,
                size: 28,
              ),
            ),
          ),
          12.szH,
          Text(
            LocaleKeys.walletNoTransactions,
            textAlign: TextAlign.center,
            style: context.textStyle.s13.medium.setColor(AppColors.neutral600),
          ),
        ],
      ),
    );
  }
}

/// Formats a number with thousands separators, e.g. 2470 -> "2,470".
String _formatAmount(double value) {
  final String digits = value.toStringAsFixed(0);
  final StringBuffer buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i != 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}
