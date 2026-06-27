part of '../imports/view_imports.dart';

/// A selectable payment method (UI-only model kept in the entity layer style).
class _PaymentMethod {
  const _PaymentMethod({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;
}

class PaymentMethodSection extends StatefulWidget {
  const PaymentMethodSection({super.key});

  @override
  State<PaymentMethodSection> createState() => _PaymentMethodSectionState();
}

class _PaymentMethodSectionState extends State<PaymentMethodSection> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final methods = <_PaymentMethod>[
      _PaymentMethod(
        title: LocaleKeys.paymentMethodElectronic,
        subtitle: LocaleKeys.paymentMethodSecureSubtitle,
        icon: Icons.credit_card_rounded,
      ),
      _PaymentMethod(
        title: LocaleKeys.paymentMethodElectronic,
        subtitle: LocaleKeys.paymentMethodSecureSubtitle,
        icon: Icons.account_balance_wallet_rounded,
      ),
    ];
    return Container(
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppCircular.r16),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            LocaleKeys.paymentMethodTitle,
            style: context.textStyle.s14.bold.copyWith(
              color: AppColors.secondary800,
            ),
          ),
          14.szH,
          for (int i = 0; i < methods.length; i++) ...[
            if (i != 0) 10.szH,
            _MethodTile(
              method: methods[i],
              selected: _selected == i,
              onTap: () => setState(() => _selected = i),
            ),
          ],
        ],
      ),
    );
  }
}

class _MethodTile extends StatelessWidget {
  const _MethodTile({
    required this.method,
    required this.selected,
    required this.onTap,
  });

  final _PaymentMethod method;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary50 : AppColors.white,
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(AppCircular.r12),
        ),
        child: Row(
          children: [
            Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(
                color: selected ? AppColors.white : AppColors.greyLightActive,
                border: Border.all(
                  color: selected ? AppColors.primary100 : AppColors.border,
                ),
                borderRadius: BorderRadius.circular(AppCircular.r10),
              ),
              child: Center(
                child: Icon(
                  method.icon,
                  size: 20.r,
                  color: selected
                      ? AppColors.primary700
                      : AppColors.neutral600,
                ),
              ),
            ),
            12.szW,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    method.title,
                    textAlign: TextAlign.end,
                    style: context.textStyle.s14.medium.copyWith(
                      color: AppColors.secondary800,
                    ),
                  ),
                  4.szH,
                  Text(
                    method.subtitle,
                    textAlign: TextAlign.end,
                    style: context.textStyle.s12.regular.copyWith(
                      color: AppColors.neutral600,
                    ),
                  ),
                ],
              ),
            ),
            12.szW,
            _SelectBadge(selected: selected),
          ],
        ),
      ),
    );
  }
}

class _SelectBadge extends StatelessWidget {
  const _SelectBadge({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22.r,
      height: 22.r,
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.grey2,
          width: 1.5,
        ),
      ),
      child: selected
          ? Center(
              child: Icon(
                Icons.check_rounded,
                size: 14.r,
                color: AppColors.white,
              ),
            )
          : null,
    );
  }
}
