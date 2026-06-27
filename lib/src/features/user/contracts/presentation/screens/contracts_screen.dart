import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/scaffolds/default_scaffold.dart';
import '../../entity/contract_template.dart';
import 'contract_detail_screen.dart';

/// Lists the saved contract templates (pre-agreed milestone offers) the
/// provider can send to a client.
class ContractsScreen extends StatelessWidget {
  const ContractsScreen({super.key, required this.providerName});

  final String providerName;

  @override
  Widget build(BuildContext context) {
    final templates = ContractTemplate.templates;
    return DefaultScaffold(
      title: LocaleKeys.contractsTitle,
      body: ListView.separated(
        padding: EdgeInsets.fromLTRB(
          AppPadding.pW16,
          AppPadding.pH16,
          AppPadding.pW16,
          AppPadding.pH20,
        ),
        itemCount: templates.length + 1,
        separatorBuilder: (_, _) => 12.szH,
        itemBuilder: (context, i) {
          if (i == 0) {
            return Text(
              LocaleKeys.contractsSubtitle,
              style: context.textStyle.s13.regular.setHintColor.copyWith(
                height: 1.6,
              ),
            );
          }
          final t = templates[i - 1];
          return _ContractTemplateCard(
            template: t,
            onTap: () => Go.to(
              ContractDetailScreen(template: t, providerName: providerName),
            ),
          );
        },
      ),
    );
  }
}

class _ContractTemplateCard extends StatelessWidget {
  const _ContractTemplateCard({required this.template, required this.onTap});

  final ContractTemplate template;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(AppPadding.pW16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          border: Border.all(color: AppColors.border),
          boxShadow: [AppColors.containerShadow],
        ),
        child: Row(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    template.nameKey,
                    style: context.textStyle.s14.bold.setMainTextColor,
                  ),
                  6.szH,
                  Row(
                    children: [
                      Icon(
                        Icons.flag_rounded,
                        size: 13.r,
                        color: AppColors.neutral400,
                      ),
                      4.szW,
                      Text(
                        '${template.milestones.length} ${LocaleKeys.contractPhasesCount}',
                        style: context.textStyle.s11.regular.copyWith(
                          color: AppColors.neutral600,
                        ),
                      ),
                      10.szW,
                      Text(
                        '${template.total} ${LocaleKeys.walletCurrency}',
                        style: context.textStyle.s12.bold.copyWith(
                          color: AppColors.primary600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_left_rounded,
              size: 22.r,
              color: AppColors.neutral400,
            ),
          ],
        ),
      ),
    );
  }
}
