part of '../imports/view_imports.dart';

class _AuthBottomActions extends StatelessWidget {
  const _AuthBottomActions({
    required this.buttonTitle,
    required this.onTap,
    this.secondaryPrefix,
    this.secondaryAction,
    this.onSecondaryTap,
  });

  final String buttonTitle;
  final Future<void> Function() onTap;
  final String? secondaryPrefix;
  final String? secondaryAction;
  final VoidCallback? onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LoadingButton(
          title: buttonTitle,
          color: AppColors.primary,
          borderRadius: 16.r,
          onTap: onTap,
        ),
        if (secondaryPrefix != null && secondaryAction != null) ...[
          10.szH,
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onSecondaryTap,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '$secondaryPrefix ',
                    style: context.textStyle.s12.medium.setHintColor,
                  ),
                  TextSpan(
                    text: secondaryAction,
                    style: context.textStyle.s12.bold.setPrimaryColor,
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ],
    );
  }
}
