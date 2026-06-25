part of '../imports/view_imports.dart';

class _AuthFieldLabel extends StatelessWidget {
  const _AuthFieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      textAlign: TextAlign.right,
      style: context.textStyle.s12.bold.copyWith(color: AppColors.main, height: 1.25),
    );
  }
}
