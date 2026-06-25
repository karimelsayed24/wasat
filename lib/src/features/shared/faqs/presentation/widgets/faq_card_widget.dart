part of '../imports/view_imports.dart';

class _FaqCardWidget extends StatefulWidget {
  final FaqEntity faqEntity;

  const _FaqCardWidget({required this.faqEntity});

  @override
  State<_FaqCardWidget> createState() => _FaqCardWidgetState();
}

class _FaqCardWidgetState extends State<_FaqCardWidget> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isExpanded ? AppColors.primary50 : AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(
          color: isExpanded ? AppColors.primary100 : AppColors.border,
        ),
        boxShadow: [AppColors.containerShadow],
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: EdgeInsetsDirectional.symmetric(
            horizontal: AppPadding.pW16,
            vertical: AppPadding.pH4,
          ),
          childrenPadding: EdgeInsetsDirectional.only(
            start: AppPadding.pW16,
            end: AppPadding.pW16,
            bottom: AppPadding.pH16,
          ),
          backgroundColor: Colors.transparent,
          collapsedBackgroundColor: Colors.transparent,
          title: Text(
            widget.faqEntity.question,
            style: const TextStyle().setMainTextColor.s13.medium,
          ),
          trailing: AnimatedRotation(
            turns: isExpanded ? 0.5 : 0,
            duration: const Duration(milliseconds: 200),
            child: Icon(
              Icons.keyboard_arrow_down_rounded,
              size: AppSize.sH20,
              color: isExpanded ? AppColors.primary : AppColors.greyDark,
            ),
          ),
          onExpansionChanged: (value) => setState(() => isExpanded = value),
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                widget.faqEntity.answer,
                style: const TextStyle().setSecondryColor.s12.regular,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
