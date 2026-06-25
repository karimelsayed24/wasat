// part of '../imports/view_imports.dart';

// class PackagesScreen extends StatelessWidget {
//   const PackagesScreen({super.key});

//   Future<void> _onSubscribe(BuildContext context) async {
//     await AuthSuccessDialog.show(
//       context,
//       message: LocaleKeys.authSuccessSubscription,
//     );
//     if (!context.mounted) return;
//     Go.offAll(const HomeScreen());
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             const _AuthHeaderWidget(showBack: false),
//             Expanded(
//               child: ListView.separated(
//                 padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 24.h),
//                 itemBuilder: (_, _) => _PackageCardWidget(
//                   name: LocaleKeys.authPackageName,
//                   description: LocaleKeys.authPackageDescription,
//                   duration: LocaleKeys.authPackageDuration,
//                   adsCount: 5,
//                   priceBeforeTax: 99,
//                   vat: 14.85,
//                   total: 113.85,
//                   onSubscribe: () => _onSubscribe(context),
//                 ),
//                 separatorBuilder: (_, _) => 12.szH,
//                 itemCount: 3,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
