import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/flavor/app_flavor.dart';
import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/scaffolds/default_scaffold.dart';
import '../../../home_tabs/my_booking_tab/entity/booking_entity.dart';
import '../../../home_tabs/my_booking_tab/entity/orders_store.dart';

class ContractReviewScreen extends StatefulWidget {
  final BookingEntity booking;

  const ContractReviewScreen({super.key, required this.booking});

  @override
  State<ContractReviewScreen> createState() => _ContractReviewScreenState();
}

class _ContractReviewScreenState extends State<ContractReviewScreen> {
  final _termController = TextEditingController();

  @override
  void dispose() {
    _termController.dispose();
    super.dispose();
  }

  void _addTerm() {
    if (_termController.text.trim().isEmpty) return;
    OrdersStore.instance.addContractTerm(
      widget.booking.id,
      _termController.text.trim(),
      FlavorConfig.isProvider ? 'provider' : 'client',
    );
    _termController.clear();
    setState(() {});
  }

  void _sign() {
    OrdersStore.instance.signContract(
      widget.booking.id,
      isProvider: FlavorConfig.isProvider,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<BookingEntity>>(
      valueListenable: OrdersStore.instance.orders,
      builder: (context, orders, _) {
        final booking = orders.firstWhere(
          (o) => o.id == widget.booking.id,
          orElse: () => widget.booking,
        );
        final isSigned =
            booking.status == BookingStatus.approvedPendingPayment ||
            booking.status == BookingStatus.current;
        final mySignature = FlavorConfig.isProvider
            ? booking.signedByProvider
            : booking.signedByClient;

        return DefaultScaffold(
          title: 'مراجعة العقد',
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(AppPadding.pW16),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _SectionHeader(title: 'معلومات المشروع'),
                      _InfoCard(
                        items: [
                          _InfoItem(
                            label: 'عنوان المشروع',
                            value: booking.serviceTitle,
                          ),
                          _InfoItem(
                            label: 'وصف الخدمة',
                            value: booking.serviceDescription,
                          ),
                        ],
                      ),
                      20.szH,
                      const _SectionHeader(title: 'عرض مقدم الخدمة'),
                      _InfoCard(
                        items: [
                          _InfoItem(
                            label: 'السعر المتفق عليه',
                            value:
                                '${booking.price} ${LocaleKeys.walletCurrency}',
                          ),
                          _InfoItem(
                            label: 'مدة التنفيذ',
                            value: booking.duration.isEmpty
                                ? 'حسب المراحل'
                                : booking.duration,
                          ),
                          const _InfoItem(
                            label: 'عدد المراجعات',
                            value: '2 مراجعة',
                          ),
                        ],
                      ),
                      20.szH,
                      const _SectionHeader(title: 'شروط المنصة (للقراءة فقط)'),
                      _PlatformTermsCard(),
                      20.szH,
                      _SectionHeader(
                        title: 'شروط إضافية',
                        trailing: isSigned
                            ? null
                            : IconButton(
                                icon: const Icon(
                                  Icons.add_circle_outline,
                                  color: AppColors.primary,
                                ),
                                onPressed: () => _showAddTermDialog(),
                              ),
                      ),
                      if (booking.additionalTerms.isEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          child: Text(
                            'لا توجد شروط إضافية حتى الآن',
                            textAlign: TextAlign.center,
                            style: context.textStyle.s12.regular.setHintColor,
                          ),
                        )
                      else
                        ...booking.additionalTerms.map(
                          (term) => _TermCard(
                            term: term,
                            onAccept: isSigned
                                ? null
                                : () {
                                    OrdersStore.instance.updateTermStatus(
                                      booking.id,
                                      term,
                                      TermStatus.accepted,
                                    );
                                    setState(() {});
                                  },
                            onReject: isSigned
                                ? null
                                : () {
                                    OrdersStore.instance.updateTermStatus(
                                      booking.id,
                                      term,
                                      TermStatus.rejected,
                                    );
                                    setState(() {});
                                  },
                          ),
                        ),
                      20.szH,
                      const _SectionHeader(title: 'الحالة والموافقة'),
                      _SignatureStatusCard(booking: booking),
                      30.szH,
                    ],
                  ),
                ),
              ),
              if (!isSigned && !mySignature) _BottomActionBar(onSign: _sign),
            ],
          ),
        );
      },
    );
  }

  void _showAddTermDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('إضافة شرط جديد', style: context.textStyle.s16.bold),
        content: TextField(
          controller: _termController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'اكتب الشرط هنا...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              _addTerm();
              Navigator.pop(context);
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  const _SectionHeader({required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: context.textStyle.s14.bold.setMainTextColor),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final List<_InfoItem> items;
  const _InfoCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.h),
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: items),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;
  const _InfoItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label: ', style: context.textStyle.s12.medium.setHintColor),
          Expanded(
            child: Text(
              value,
              style: context.textStyle.s12.semiBold.setMainTextColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _PlatformTermsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.h),
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        color: AppColors.neutral50,
        borderRadius: BorderRadius.circular(AppCircular.r16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PlatformTerm(text: 'سياسة الدفع عبر نظام الضمان (Escrow).'),
          _PlatformTerm(text: 'سياسة الاسترداد والإلغاء المعتمدة.'),
          _PlatformTerm(text: 'آلية حل النزاعات وحقوق الطرفين.'),
          _PlatformTerm(text: 'شروط تحرير الدفعات بعد الانتهاء.'),
        ],
      ),
    );
  }
}

class _PlatformTerm extends StatelessWidget {
  final String text;
  const _PlatformTerm({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 16.r,
            color: AppColors.primary,
          ),
          10.szW,
          Expanded(
            child: Text(
              text,
              style: context.textStyle.s11.regular.setMainTextColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _TermCard extends StatelessWidget {
  final ContractTerm term;
  final VoidCallback? onAccept;
  final VoidCallback? onReject;

  const _TermCard({required this.term, this.onAccept, this.onReject});

  @override
  Widget build(BuildContext context) {
    final isPending = term.status == TermStatus.pending;
    final isMine =
        (term.addedBy == 'provider' && FlavorConfig.isProvider) ||
        (term.addedBy == 'client' && FlavorConfig.isUser);

    return Container(
      margin: EdgeInsets.only(top: 12.h),
      padding: EdgeInsets.all(AppPadding.pW12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _StatusChip(status: term.status),
              const Spacer(),
              Text(
                term.addedBy == 'provider'
                    ? 'أضافه: مقدم الخدمة'
                    : 'أضافه: العميل',
                style: context.textStyle.s10.regular.setHintColor,
              ),
            ],
          ),
          10.szH,
          Text(
            term.content,
            style: context.textStyle.s12.regular.setMainTextColor,
          ),
          if (isPending && !isMine && onAccept != null) ...[
            12.szH,
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onAccept,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: Colors.white,
                      minimumSize: Size(0, 36.h),
                    ),
                    child: const Text('قبول'),
                  ),
                ),
                10.szW,
                Expanded(
                  child: OutlinedButton(
                    onPressed: onReject,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                      minimumSize: Size(0, 36.h),
                    ),
                    child: const Text('رفض'),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final TermStatus status;
  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;
    switch (status) {
      case TermStatus.pending:
        color = AppColors.warning;
        label = 'قيد الانتظار';
        break;
      case TermStatus.accepted:
        color = AppColors.success;
        label = 'مقبول';
        break;
      case TermStatus.rejected:
        color = AppColors.error;
        label = 'مرفوض';
        break;
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Text(
        label,
        style: context.textStyle.s10.medium.copyWith(color: color),
      ),
    );
  }
}

class _SignatureStatusCard extends StatelessWidget {
  final BookingEntity booking;
  const _SignatureStatusCard({required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.h),
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _SignRow(label: 'توقيع العميل', signed: booking.signedByClient),
          12.szH,
          _SignRow(
            label: 'توقيع مقدم الخدمة',
            signed: booking.signedByProvider,
          ),
        ],
      ),
    );
  }
}

class _SignRow extends StatelessWidget {
  final String label;
  final bool signed;
  const _SignRow({required this.label, required this.signed});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          signed ? Icons.check_circle : Icons.radio_button_unchecked,
          color: signed ? AppColors.success : AppColors.neutral400,
          size: 18.r,
        ),
        10.szW,
        Text(label, style: context.textStyle.s12.medium.setMainTextColor),
        const Spacer(),
        if (signed)
          Text(
            'تم التوقيع',
            style: context.textStyle.s10.semiBold.copyWith(
              color: AppColors.success,
            ),
          ),
      ],
    );
  }
}

class _BottomActionBar extends StatelessWidget {
  final VoidCallback onSign;
  const _BottomActionBar({required this.onSign});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [AppColors.containerShadow],
      ),
      child: LoadingButton(
        title: 'الموافقة والتوقيع',
        onTap: () async => onSign(),
      ),
    );
  }
}
