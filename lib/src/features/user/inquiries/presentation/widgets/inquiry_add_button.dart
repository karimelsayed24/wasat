part of '../imports/view_imports.dart';

class _InquiryAddButton extends StatelessWidget {
  const _InquiryAddButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Go.to(const AddInquiryScreen()),
      behavior: HitTestBehavior.opaque,
      child: AppAssets.svg.appSvg.addInq.svg(
       
      ),
    );
  }
}
