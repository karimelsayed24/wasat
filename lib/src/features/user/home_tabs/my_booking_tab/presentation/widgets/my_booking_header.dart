part of '../imports/view_imports.dart';

class _MyBookingHeader extends StatelessWidget {
  const _MyBookingHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 0),
      child: Text(
        LocaleKeys.myBookingsTitle,
        style: context.textStyle.s18.bold.setMainTextColor,
      ),
    );
  }
}
