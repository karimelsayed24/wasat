part of '../imports/view_imports.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const _AuthHeaderWidget(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 23.w),
              child: Text(
                LocaleKeys.authTermsTitle,
                style: context.textStyle.s14.bold.setPrimaryColor,
              ),
            ),
            24.szH,
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 34.w),
                child: Text(
                  LocaleKeys.authTermsContent,
                  textAlign: TextAlign.right,
                  style: context.textStyle.s12.regular.setHintColor.copyWith(
                    height: 1.6,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
