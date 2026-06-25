// part of '../imports/view_imports.dart';

// class _OffersAppBar extends StatelessWidget {
//   const _OffersAppBar();

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.fromLTRB(25.w, 10.h, 25.w, 0),
//       child: Row(
//         children: [
//           _CircleIconButton(
//             icon: Icons.notifications_none_rounded,
//             onTap: () {},
//           ),
//           12.szW,
//           _CircleIconButton(
//             icon: Icons.search_rounded,
//             onTap: () {},
//           ),
//           Expanded(
//             child: Center(
//               child: Text(
             
//                 style: context.textStyle.s14.bold.copyWith(
//                   color: AppColors.primary700,
//                 ),
//               ),
//             ),
//           ),
//           GestureDetector(
//             onTap: () => Go.back(),
//             behavior: HitTestBehavior.opaque,
//             child: SizedBox(
//               width: 26.r,
//               height: 26.r,
//               child: Icon(
//                 context.isRight
//                     ? Icons.arrow_forward_ios_rounded
//                     : Icons.arrow_back_ios_rounded,
//                 size: 18.r,
//                 color: AppColors.primary700,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _CircleIconButton extends StatelessWidget {
//   const _CircleIconButton({required this.icon, required this.onTap});

//   final IconData icon;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       behavior: HitTestBehavior.opaque,
//       child: Container(
//         width: 26.r,
//         height: 26.r,
//         decoration: const BoxDecoration(
//           color: AppColors.secondary50,
//           shape: BoxShape.circle,
//         ),
//         child: Center(
//           child: Icon(icon, size: 16.r, color: AppColors.primary700),
//         ),
//       ),
//     );
//   }
// }
