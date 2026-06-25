import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../cubits/get_profile_cubit.dart';
import '../../../../../../models/get_profile_params.dart';
import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/assets.gen.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/shared/cubits/user_cubit/user_cubit.dart';
import '../../../../../core/widgets/image_widgets/cached_image.dart';
import '../../../../../core/widgets/inner_app_bar.dart';
import '../../../edit_profile/presentation/screens/edit_profile_screen.dart';

class ProfileInfoScreen extends StatefulWidget {
  const ProfileInfoScreen({super.key});

  @override
  State<ProfileInfoScreen> createState() => _ProfileInfoScreenState();
}

class _ProfileInfoScreenState extends State<ProfileInfoScreen> {
  final _cubit = GetProfileCubit();
  late String _name = UserCubit.instance.user.fullName;
  late String _phone = UserCubit.instance.user.phoneNumber;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _cubit.getProfile(GetProfileParams());
    if (!mounted || !_cubit.state.isSuccess) return;
    final user = _cubit.state.data!.data;
    setState(() {
      _name = user.name;
      _phone = user.phone;
    });
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              12.szH,
              InnerAppBar(
                title: LocaleKeys.profile,
                showSearch: true,
              ),
              22.szH,
              _ProfileHeader(name: _name),
              24.szH,
              _Field(
                label: LocaleKeys.editProfileNameLabel,
                value: _name,
              ),
              16.szH,
              _PhoneField(
                label: LocaleKeys.profileViewPhoneLabel,
                value: _phone,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          alignment: AlignmentDirectional.bottomEnd,
          children: [
            CachedImage(
              url: UserCubit.instance.user.image,
              boxShape: BoxShape.circle,
              width: 92.r,
              height: 92.r,
              borderColor: AppColors.primary100,
              borderWidth: 2,
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Go.to(const EditProfileScreen()),
              child: Container(
                width: 28.r,
                height: 28.r,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
                child: Center(
                  child: Icon(
                    Icons.edit_rounded,
                    size: 14.r,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        12.szH,
        Text(
          name,
          textAlign: TextAlign.center,
          style: context.textStyle.s16.medium.setMainTextColor,
        ),
      ],
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            label,
            style: context.textStyle.s12.medium.copyWith(
              color: AppColors.greyDarkActive,
            ),
          ),
        ),
        8.szH,
        Container(
          height: 52.h,
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          alignment: AlignmentDirectional.centerStart,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppCircular.r12),
            border: Border.all(color: AppColors.border),
            boxShadow: [AppColors.containerShadow],
          ),
          child: Text(
            value,
            style: context.textStyle.s13.medium.setMainTextColor,
          ),
        ),
      ],
    );
  }
}

class _PhoneField extends StatelessWidget {
  const _PhoneField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            label,
            style: context.textStyle.s12.medium.copyWith(
              color: AppColors.greyDarkActive,
            ),
          ),
        ),
        8.szH,
        Container(
          height: 52.h,
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppCircular.r12),
            border: Border.all(color: AppColors.border),
            boxShadow: [AppColors.containerShadow],
          ),
          child: Row(
            children: [
              Container(
                width: 27.w,
                height: 19.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                ),
                clipBehavior: Clip.antiAlias,
                child: AppAssets.svg.appSvg.arFlag.image(
                  width: 27.w,
                  height: 19.h,
                  fit: BoxFit.cover,
                ),
              ),
              8.szW,
              Text(
                value,
                style: context.textStyle.s13.medium.setMainTextColor,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
