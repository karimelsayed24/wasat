import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../config/language/locale_keys.g.dart';
import '../../../../../../config/res/assets.gen.dart';
import '../../../../../../config/res/config_imports.dart';
import '../../../../../../core/extensions/context_extension.dart';
import '../../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../../core/navigation/navigator.dart';
import '../../../../consultation_chat/presentation/screens/consultation_chat_screen.dart';
import '../../../../localization/presentation/screens/localization_screen.dart';

class _PinData {
  final double top;
  final double left;
  final IconData icon;
  final String name;
  final double rating;

  const _PinData({
    required this.top,
    required this.left,
    required this.icon,
    required this.name,
    required this.rating,
  });
}

class MapTabView extends StatefulWidget {
  const MapTabView({super.key});

  @override
  State<MapTabView> createState() => _MapTabViewState();
}

class _MapTabViewState extends State<MapTabView> {
  int? _selectedIndex;

  late final List<_PinData> _pins = [
    _PinData(
      top: 0.25,
      left: 0.25,
      icon: Icons.local_cafe,
      name: LocaleKeys.categoryCafe,
      rating: 4.2,
    ),
    _PinData(
      top: 0.20,
      left: 0.65,
      icon: Icons.school,
      name: LocaleKeys.mapPinSchoolLabel,
      rating: 4.5,
    ),
    _PinData(
      top: 0.40,
      left: 0.40,
      icon: Icons.directions_car,
      name: LocaleKeys.mapPinCarWash,
      rating: 4.0,
    ),
    _PinData(
      top: 0.55,
      left: 0.20,
      icon: Icons.settings,
      name: LocaleKeys.mapPinMaintenanceCenter,
      rating: 3.8,
    ),
    _PinData(
      top: 0.60,
      left: 0.55,
      icon: Icons.restaurant,
      name: LocaleKeys.mapPinRestaurant,
      rating: 4.6,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onTap: () => setState(() => _selectedIndex = null),
            behavior: HitTestBehavior.opaque,
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://maps.googleapis.com/maps/api/staticmap?center=Riyadh,SA&zoom=12&size=600x900&scale=2&maptype=roadmap',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(color: Colors.black.withValues(alpha: 0.04)),
            ),
          ),
          for (var i = 0; i < _pins.length; i++)
            _MapPin(
              data: _pins[i],
              expanded: _selectedIndex == i,
              onTap: () => setState(
                () => _selectedIndex = _selectedIndex == i ? null : i,
              ),
            ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(18.w, 8.h, 18.w, 0),
                child: const _MapSearchBar(),
              ),
            ),
          ),
          Positioned(
            bottom: 100.h,
            right: 18.w,
            child: GestureDetector(
              onTap: () => Go.to(const LocalizationScreen()),
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(22.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.my_location,
                  size: 20.r,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  const _MapPin({
    required this.data,
    required this.expanded,
    required this.onTap,
  });

  final _PinData data;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Positioned(
      top: size.height * data.top,
      left: size.width * data.left,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onTap,
            behavior: HitTestBehavior.opaque,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 2),
                  ),
                  child: Icon(data.icon, size: 20.r, color: AppColors.white),
                ),
                Transform.translate(
                  offset: Offset(0, -4.h),
                  child: Icon(
                    Icons.arrow_drop_down,
                    size: 20.r,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          if (expanded) ...[
            2.szH,
            _PinInfoCard(data: data),
          ],
        ],
      ),
    );
  }
}

class _PinInfoCard extends StatelessWidget {
  const _PinInfoCard({required this.data});

  final _PinData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240.w,
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    data.rating.toStringAsFixed(0),
                    style: context.textStyle.s13.bold.copyWith(
                      color: AppColors.greyDarkActive,
                    ),
                  ),
                  4.szW,
                  Icon(
                    Icons.star,
                    size: 16.r,
                    color: const Color(0xFFFFA800),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                data.name,
                style: context.textStyle.s13.bold.setMainTextColor,
              ),
              10.szW,
              Container(
                width: 38.r,
                height: 38.r,
                decoration: BoxDecoration(
                  color: AppColors.grey1,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Icon(
                  Icons.storefront,
                  size: 20.r,
                  color: AppColors.neutral400,
                ),
              ),
            ],
          ),
          12.szH,
          Row(
            children: [
              GestureDetector(
                onTap: () => Go.to(
                  ConsultationChatScreen(presenterName: data.name),
                ),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: AppAssets.svg.appSvg.message.svg(
                    width: 18.r,
                    height: 18.r,
                    colorFilter: const ColorFilter.mode(
                      AppColors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              Text(
                LocaleKeys.mapPinStatusOpen,
                style: context.textStyle.s12.medium.copyWith(
                  color: AppColors.greyDarkActive,
                ),
              ),
              6.szW,
              Container(
                width: 12.r,
                height: 12.r,
                decoration: const BoxDecoration(
                  color: Color(0xFF22C55E),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MapSearchBar extends StatelessWidget {
  const _MapSearchBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 30.r,
          height: 30.r,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(15.r),
          ),
          child: Icon(
            Icons.arrow_forward_ios,
            size: 14.r,
            color: AppColors.main,
          ),
        ),
        10.szW,
        Expanded(
          child: Container(
            height: 38.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 6,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    LocaleKeys.mapSearchHint,
                    textAlign: TextAlign.right,
                    style: context.textStyle.s11.regular.copyWith(
                      color: AppColors.greyDarkActive,
                    ),
                  ),
                ),
                Icon(Icons.search, size: 16.r, color: AppColors.neutral400),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
