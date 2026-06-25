// part of '../imports/view_imports.dart';

// class LanguageSwitchWidget extends StatelessWidget {
//   const LanguageSwitchWidget({super.key});

//   static const Color _trackColor = Color(0xFFEEEEEE);
//   static const String _arFlag = 'assets/svg/app_svg/ar_flag.png';
//   static const String _enFlag = 'assets/svg/app_svg/en_flag.png';

//   @override
//   Widget build(BuildContext context) {
//     final isArabic = Languages.currentLanguage == Languages.arabic;

//     return GestureDetector(
//       behavior: HitTestBehavior.opaque,
//       onTap: () {
//         Languages.setLocaleWithContext(
//           context,
//           isArabic ? Languages.english : Languages.arabic,
//         );
//       },
//       child: Directionality(
//         textDirection: TextDirection.ltr,
//         child: Container(
//           width: 44.w,
//           height: 24.h,
//           padding: EdgeInsets.all(3.r),
//           decoration: BoxDecoration(
//             color: _trackColor,
//             borderRadius: BorderRadius.circular(40.r),
//           ),
//           child: AnimatedAlign(
//             alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
//             duration: const Duration(milliseconds: 220),
//             curve: Curves.easeOut,
//             child: Container(
//               width: 18.r,
//               height: 18.r,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withValues(alpha: 0.12),
//                     blurRadius: 4,
//                   ),
//                 ],
//               ),
//               child: ClipOval(
//                 child: Image.asset(
//                   isArabic ? _arFlag : _enFlag,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
