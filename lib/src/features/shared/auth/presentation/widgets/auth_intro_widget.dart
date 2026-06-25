part of '../imports/view_imports.dart';

class _AuthIntroWidget extends StatelessWidget {
  const _AuthIntroWidget({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          textAlign: TextAlign.right,
          style: context.textStyle.s22.bold.copyWith(color: AppColors.main, height: 1.3),
        ),
        8.szH,
        Text(
          subtitle,
          textAlign: TextAlign.right,
          style: context.textStyle.s14.medium.setHintColor.copyWith(height: 1.5),
        ),
      ],
    );
  }
}
