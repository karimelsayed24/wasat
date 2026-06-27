import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/fields/text_fields/default_text_field.dart';
import '../../../../../core/widgets/scaffolds/default_scaffold.dart';
import '../../../../user/home_tabs/my_booking_tab/entity/booking_entity.dart';
import '../../../../user/home_tabs/my_booking_tab/entity/orders_store.dart';

/// Editable draft of a single execution phase (milestone) in a price offer.
class _MilestoneDraft {
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final priceController = TextEditingController();
  DateTime? start;
  DateTime? end;

  int get price => int.tryParse(priceController.text.trim()) ?? 0;

  void dispose() {
    titleController.dispose();
    descController.dispose();
    priceController.dispose();
  }
}

/// Provider flavor — compose a price offer made of one or more milestones,
/// each with its own title, description, price and date range.
class CreateOfferScreen extends StatefulWidget {
  const CreateOfferScreen({super.key, required this.orderId});

  /// The incoming order this offer is for.
  final String orderId;

  @override
  State<CreateOfferScreen> createState() => _CreateOfferScreenState();
}

class _CreateOfferScreenState extends State<CreateOfferScreen> {
  final List<_MilestoneDraft> _milestones = [_MilestoneDraft()];

  int get _total => _milestones.fold(0, (sum, m) => sum + m.price);

  @override
  void dispose() {
    for (final m in _milestones) {
      m.dispose();
    }
    super.dispose();
  }

  void _addMilestone() =>
      setState(() => _milestones.add(_MilestoneDraft()));

  void _removeMilestone(int index) {
    setState(() {
      _milestones[index].dispose();
      _milestones.removeAt(index);
    });
  }

  Future<void> _pickDate(_MilestoneDraft m, {required bool isStart}) async {
    final now = DateTime(2026, 6, 25);
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(2030),
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        m.start = picked;
      } else {
        m.end = picked;
      }
    });
  }

  String _fmt(DateTime? d) => d == null ? '' : '${d.day}/${d.month}';

  Future<void> _onSend() async {
    final milestones = [
      for (final m in _milestones)
        OrderMilestone(
          title: m.titleController.text.trim(),
          description: m.descController.text.trim(),
          price: m.price,
          startDate: _fmt(m.start),
          endDate: _fmt(m.end),
        ),
    ];
    OrdersStore.instance.sendOffer(widget.orderId, milestones);
    Go.back();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultScaffold(
      title: LocaleKeys.offerCreateTitle,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  8.szH,
                  Text(
                    LocaleKeys.offerCreateSubtitle,
                    style: context.textStyle.s13.regular.setHintColor,
                  ),
                  16.szH,
                  ...List.generate(_milestones.length, (i) {
                    return Padding(
                      padding: EdgeInsetsDirectional.only(bottom: 12.h),
                      child: _MilestoneCard(
                        index: i,
                        draft: _milestones[i],
                        canRemove: _milestones.length > 1,
                        onRemove: () => _removeMilestone(i),
                        onPickStart: () =>
                            _pickDate(_milestones[i], isStart: true),
                        onPickEnd: () =>
                            _pickDate(_milestones[i], isStart: false),
                        onPriceChanged: () => setState(() {}),
                      ),
                    );
                  }),
                  8.szH,
                  _AddMilestoneButton(onTap: _addMilestone),
                  16.szH,
                ],
              ),
            ),
          ),
          _OfferBottomBar(total: _total, onSend: _onSend),
        ],
      ),
    );
  }
}

class _MilestoneCard extends StatelessWidget {
  const _MilestoneCard({
    required this.index,
    required this.draft,
    required this.canRemove,
    required this.onRemove,
    required this.onPickStart,
    required this.onPickEnd,
    required this.onPriceChanged,
  });

  final int index;
  final _MilestoneDraft draft;
  final bool canRemove;
  final VoidCallback onRemove;
  final VoidCallback onPickStart;
  final VoidCallback onPickEnd;
  final VoidCallback onPriceChanged;

  String _fmt(DateTime? d) =>
      d == null ? LocaleKeys.milestoneSelectDate : '${d.year}/${d.month}/${d.day}';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.pW12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 10.w,
                  vertical: 4.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary50,
                  borderRadius: BorderRadius.circular(AppCircular.r20),
                ),
                child: Text(
                  '${LocaleKeys.offerMilestone} ${index + 1}',
                  style: context.textStyle.s12.bold.copyWith(
                    color: AppColors.primary700,
                  ),
                ),
              ),
              const Spacer(),
              if (canRemove)
                GestureDetector(
                  onTap: onRemove,
                  behavior: HitTestBehavior.opaque,
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: 20.r,
                    color: AppColors.error,
                  ),
                ),
            ],
          ),
          14.szH,
          _FieldLabel(LocaleKeys.milestoneTitleLabel),
          8.szH,
          DefaultTextField(
            controller: draft.titleController,
            title: LocaleKeys.milestoneTitleHint,
            textAlign: TextAlign.right,
            fillColor: AppColors.greyLight,
            hasBorderColor: false,
            borderRadius: BorderRadius.circular(AppCircular.r12),
          ),
          12.szH,
          _FieldLabel(LocaleKeys.milestoneDescLabel),
          8.szH,
          DefaultTextField(
            controller: draft.descController,
            textAlign: TextAlign.right,
            inputType: TextInputType.multiline,
            maxLines: 3,
            fillColor: AppColors.greyLight,
            hasBorderColor: false,
            borderRadius: BorderRadius.circular(AppCircular.r12),
          ),
          12.szH,
          _FieldLabel(LocaleKeys.milestonePriceLabel),
          8.szH,
          DefaultTextField(
            controller: draft.priceController,
            textAlign: TextAlign.right,
            inputType: TextInputType.number,
            fillColor: AppColors.greyLight,
            hasBorderColor: false,
            borderRadius: BorderRadius.circular(AppCircular.r12),
            onChanged: (_) => onPriceChanged(),
          ),
          12.szH,
          Row(
            children: [
              Expanded(
                child: _DateField(
                  label: LocaleKeys.milestoneStartDate,
                  value: _fmt(draft.start),
                  isPlaceholder: draft.start == null,
                  onTap: onPickStart,
                ),
              ),
              10.szW,
              Expanded(
                child: _DateField(
                  label: LocaleKeys.milestoneEndDate,
                  value: _fmt(draft.end),
                  isPlaceholder: draft.end == null,
                  onTap: onPickEnd,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.isPlaceholder,
    required this.onTap,
  });

  final String label;
  final String value;
  final bool isPlaceholder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(label),
        8.szH,
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.greyLight,
              borderRadius: BorderRadius.circular(AppCircular.r12),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  size: 16.r,
                  color: AppColors.primary,
                ),
                8.szW,
                Expanded(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyle.s12.regular.copyWith(
                      color: isPlaceholder
                          ? AppColors.hintText
                          : AppColors.main,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(label, style: context.textStyle.s13.medium.setMainTextColor);
  }
}

class _AddMilestoneButton extends StatelessWidget {
  const _AddMilestoneButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.primary50,
          borderRadius: BorderRadius.circular(AppCircular.r12),
          border: Border.all(color: AppColors.primary100),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_rounded, size: 20.r, color: AppColors.primary),
            8.szW,
            Text(
              LocaleKeys.offerAddMilestone,
              style: context.textStyle.s14.bold.copyWith(
                color: AppColors.primary700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfferBottomBar extends StatelessWidget {
  const _OfferBottomBar({required this.total, required this.onSend});

  final int total;
  final Future<void> Function() onSend;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppPadding.pW16,
        AppPadding.pH12,
        AppPadding.pW16,
        AppPadding.pH16,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [AppColors.containerShadow],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  LocaleKeys.offerTotalLabel,
                  style: context.textStyle.s14.medium.setHintColor,
                ),
                const Spacer(),
                Text(
                  '$total',
                  style: context.textStyle.s20.bold.copyWith(
                    color: AppColors.primary700,
                  ),
                ),
              ],
            ),
            12.szH,
            LoadingButton(
              title: LocaleKeys.offerSendButton,
              color: AppColors.primary,
              borderRadius: AppCircular.r16,
              onTap: onSend,
            ),
          ],
        ),
      ),
    );
  }
}
