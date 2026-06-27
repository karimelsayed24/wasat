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
import '../../../home/presentation/imports/view_imports.dart';
import '../../../home_tabs/my_booking_tab/entity/booking_entity.dart';
import '../../../home_tabs/my_booking_tab/entity/orders_store.dart';
import '../../entity/contract_template.dart';

/// Editable contract builder. The provider fills phases (title, dates, price,
/// terms) — or a single non-phased deliverable — then sends it to the client.
class ContractDetailScreen extends StatefulWidget {
  const ContractDetailScreen({
    super.key,
    required this.template,
    required this.providerName,
  });

  final ContractTemplate template;
  final String providerName;

  @override
  State<ContractDetailScreen> createState() => _ContractDetailScreenState();
}

/// One editable phase row (controllers + picked dates).
class _PhaseDraft {
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final priceController = TextEditingController();
  final termsController = TextEditingController();
  String start = '';
  String end = '';

  _PhaseDraft({String title = '', String desc = ''}) {
    titleController.text = title;
    descController.text = desc;
  }

  int get price => int.tryParse(priceController.text.trim()) ?? 0;

  void dispose() {
    titleController.dispose();
    descController.dispose();
    priceController.dispose();
    termsController.dispose();
  }
}

class _ContractDetailScreenState extends State<ContractDetailScreen> {
  bool _phased = true;

  late final List<_PhaseDraft> _phases = [
    for (final m in widget.template.milestones)
      _PhaseDraft(title: m.title, desc: m.description),
  ];

  // Non-phased (single delivery) fields.
  final _singleDescController = TextEditingController();
  final _singlePriceController = TextEditingController();
  final _singleTermsController = TextEditingController();
  String _singleDate = '';

  @override
  void dispose() {
    for (final p in _phases) {
      p.dispose();
    }
    _singleDescController.dispose();
    _singlePriceController.dispose();
    _singleTermsController.dispose();
    super.dispose();
  }

  int get _total =>
      _phased ? _phases.fold(0, (s, p) => s + p.price) : _singlePrice;
  int get _singlePrice => int.tryParse(_singlePriceController.text.trim()) ?? 0;

  void _addPhase() => setState(() => _phases.add(_PhaseDraft()));

  void _removePhase(int i) {
    setState(() {
      _phases[i].dispose();
      _phases.removeAt(i);
    });
  }

  Future<String> _pickDate() async {
    final now = DateTime(2026, 7, 1);
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(2030),
    );
    if (picked == null) return '';
    return '${picked.day}/${picked.month}';
  }

  void _createAndSend() {
    final milestones = _phased
        ? [
            for (final p in _phases)
              OrderMilestone(
                title: p.titleController.text.trim(),
                description: p.descController.text.trim(),
                price: p.price,
                startDate: p.start,
                endDate: p.end,
                terms: p.termsController.text.trim(),
              ),
          ]
        : [
            OrderMilestone(
              title: widget.template.nameKey,
              description: _singleDescController.text.trim(),
              price: _singlePrice,
              startDate: '',
              endDate: _singleDate,
              terms: _singleTermsController.text.trim(),
            ),
          ];
    OrdersStore.instance.addContract(
      serviceTitle: widget.template.nameKey,
      providerName: widget.providerName,
      milestones: milestones,
    );
    Go.offAll(const HomeScreen(initialTabIndex: 2));
  }

  @override
  Widget build(BuildContext context) {
    return DefaultScaffold(
      title: LocaleKeys.contractDetailTitle,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  16.szH,
                  _Header(template: widget.template),
                  18.szH,
                  _ModeToggle(
                    phased: _phased,
                    onChanged: (v) => setState(() => _phased = v),
                  ),
                  18.szH,
                  if (_phased) ..._buildPhased() else _buildSingle(),
                  16.szH,
                ],
              ),
            ),
          ),
          _BottomBar(total: _total, onCreate: _createAndSend),
        ],
      ),
    );
  }

  List<Widget> _buildPhased() => [
        Text(
          LocaleKeys.orderExecutionPhases,
          style: context.textStyle.s15.bold.setMainTextColor,
        ),
        12.szH,
        for (var i = 0; i < _phases.length; i++) ...[
          _PhaseEditor(
            draft: _phases[i],
            index: i + 1,
            canRemove: _phases.length > 1,
            onRemove: () => _removePhase(i),
            onPickStart: () async {
              final d = await _pickDate();
              if (d.isNotEmpty) setState(() => _phases[i].start = d);
            },
            onPickEnd: () async {
              final d = await _pickDate();
              if (d.isNotEmpty) setState(() => _phases[i].end = d);
            },
            onPriceChanged: () => setState(() {}),
          ),
          12.szH,
        ],
        _AddPhaseButton(onTap: _addPhase),
      ];

  Widget _buildSingle() => _CardSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Label(LocaleKeys.contractSpecsLabel),
            8.szH,
            _Input(
              controller: _singleDescController,
              hint: LocaleKeys.contractSpecsHint,
              maxLines: 4,
              inputType: TextInputType.multiline,
            ),
            14.szH,
            _Label(LocaleKeys.milestonePriceLabel),
            8.szH,
            _Input(
              controller: _singlePriceController,
              inputType: TextInputType.number,
              onChanged: () => setState(() {}),
            ),
            14.szH,
            _Label(LocaleKeys.contractDeliveryDate),
            8.szH,
            _DateBox(
              value: _singleDate,
              onTap: () async {
                final d = await _pickDate();
                if (d.isNotEmpty) setState(() => _singleDate = d);
              },
            ),
          ],
        ),
      );
}

// ── header ──
class _Header extends StatelessWidget {
  const _Header({required this.template});
  final ContractTemplate template;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48.r,
          height: 48.r,
          decoration: BoxDecoration(
            color: AppColors.primary50,
            borderRadius: BorderRadius.circular(AppCircular.r12),
          ),
          child: Center(
            child: Icon(template.icon, size: 24.r, color: AppColors.primary),
          ),
        ),
        12.szW,
        Expanded(
          child: Text(
            template.nameKey,
            style: context.textStyle.s16.bold.setMainTextColor,
          ),
        ),
      ],
    );
  }
}

// ── phased / single toggle ──
class _ModeToggle extends StatelessWidget {
  const _ModeToggle({required this.phased, required this.onChanged});
  final bool phased;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: AppColors.greyLightActive,
        borderRadius: BorderRadius.circular(AppCircular.r12),
      ),
      child: Row(
        children: [
          _seg(context, LocaleKeys.contractPhased, phased, () => onChanged(true)),
          _seg(
            context,
            LocaleKeys.contractSingle,
            !phased,
            () => onChanged(false),
          ),
        ],
      ),
    );
  }

  Widget _seg(BuildContext context, String label, bool on, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 40.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: on ? AppColors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(AppCircular.r10),
            boxShadow: on ? [AppColors.containerShadow] : null,
          ),
          child: Text(
            label,
            style: context.textStyle.s13.medium.copyWith(
              color: on ? AppColors.primary : AppColors.greyDark,
            ),
          ),
        ),
      ),
    );
  }
}

// ── one editable phase ──
class _PhaseEditor extends StatelessWidget {
  const _PhaseEditor({
    required this.draft,
    required this.index,
    required this.canRemove,
    required this.onRemove,
    required this.onPickStart,
    required this.onPickEnd,
    required this.onPriceChanged,
  });

  final _PhaseDraft draft;
  final int index;
  final bool canRemove;
  final VoidCallback onRemove;
  final VoidCallback onPickStart;
  final VoidCallback onPickEnd;
  final VoidCallback onPriceChanged;

  @override
  Widget build(BuildContext context) {
    return _CardSurface(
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
                  '${LocaleKeys.offerMilestone} $index',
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
          _Label(LocaleKeys.milestoneTitleLabel),
          8.szH,
          _Input(
            controller: draft.titleController,
            hint: LocaleKeys.contractPhaseTitleHint,
          ),
          12.szH,
          _Label(LocaleKeys.milestoneDescLabel),
          8.szH,
          _Input(
            controller: draft.descController,
            maxLines: 2,
            inputType: TextInputType.multiline,
          ),
          12.szH,
          _Label(LocaleKeys.milestonePriceLabel),
          8.szH,
          _Input(
            controller: draft.priceController,
            inputType: TextInputType.number,
            onChanged: () => onPriceChanged(),
          ),
          12.szH,
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Label(LocaleKeys.milestoneStartDate),
                    8.szH,
                    _DateBox(value: draft.start, onTap: onPickStart),
                  ],
                ),
              ),
              10.szW,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Label(LocaleKeys.milestoneEndDate),
                    8.szH,
                    _DateBox(value: draft.end, onTap: onPickEnd),
                  ],
                ),
              ),
            ],
          ),
          12.szH,
          _Label(LocaleKeys.contractTermsLabel),
          8.szH,
          _Input(
            controller: draft.termsController,
            hint: LocaleKeys.contractTermsHint,
            maxLines: 2,
            inputType: TextInputType.multiline,
          ),
        ],
      ),
    );
  }
}

class _AddPhaseButton extends StatelessWidget {
  const _AddPhaseButton({required this.onTap});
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

// ── shared bits ──
class _CardSurface extends StatelessWidget {
  const _CardSurface({required this.child});
  final Widget child;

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
      child: child,
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: context.textStyle.s13.medium.setMainTextColor,
      );
}

class _Input extends StatelessWidget {
  const _Input({
    required this.controller,
    this.hint,
    this.maxLines = 1,
    this.inputType,
    this.onChanged,
  });

  final TextEditingController controller;
  final String? hint;
  final int maxLines;
  final TextInputType? inputType;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    return DefaultTextField(
      controller: controller,
      title: hint,
      textAlign: TextAlign.right,
      maxLines: maxLines,
      inputType: inputType ?? TextInputType.text,
      fillColor: AppColors.greyLight,
      hasBorderColor: false,
      borderRadius: BorderRadius.circular(AppCircular.r12),
      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
      onChanged: onChanged == null ? null : (_) => onChanged!(),
    );
  }
}

class _DateBox extends StatelessWidget {
  const _DateBox({required this.value, required this.onTap});
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final empty = value.isEmpty;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 13.h),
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
                empty ? LocaleKeys.milestoneSelectDate : value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyle.s12.regular.copyWith(
                  color: empty ? AppColors.hintText : AppColors.main,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.total, required this.onCreate});
  final int total;
  final VoidCallback onCreate;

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
                  LocaleKeys.contractTotal,
                  style: context.textStyle.s14.medium.setHintColor,
                ),
                const Spacer(),
                Text(
                  '$total ${LocaleKeys.walletCurrency}',
                  style: context.textStyle.s20.bold.copyWith(
                    color: AppColors.primary700,
                  ),
                ),
              ],
            ),
            12.szH,
            LoadingButton(
              title: LocaleKeys.contractCreateSend,
              color: AppColors.primary,
              borderRadius: AppCircular.r16,
              onTap: () async => onCreate(),
            ),
          ],
        ),
      ),
    );
  }
}
