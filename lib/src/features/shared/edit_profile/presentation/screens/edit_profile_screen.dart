import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../cubits/get_profile_cubit.dart';
import '../../../../../../cubits/update_profile_cubit.dart';
import '../../../../../../models/get_profile_params.dart';
import '../../../../../../models/update_profile_params.dart';
import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/shared/cubits/user_cubit/user_cubit.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/image_widgets/cached_image.dart';
import '../../../../../core/widgets/inner_app_bar.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final _nameController = TextEditingController(
    text: UserCubit.instance.user.fullName,
  );
  final _getProfileCubit = GetProfileCubit();
  final _updateCubit = UpdateProfileCubit();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    await _getProfileCubit.getProfile(GetProfileParams());
    if (!mounted || !_getProfileCubit.state.isSuccess) return;
    final user = _getProfileCubit.state.data!.data;
    await UserCubit.instance.updateUser(
      UserCubit.instance.user.copyWith(fullName: user.name),
    );
    if (!mounted) return;
    _nameController.text = user.name;
  }

  Future<void> _onSave() async {
    await _updateCubit.updateProfile(
      UpdateProfileParams(name: _nameController.text.trim()),
    );
    if (!mounted || !_updateCubit.state.isSuccess) return;
    final user = _updateCubit.state.data!.data;
    await UserCubit.instance.updateUser(
      UserCubit.instance.user.copyWith(fullName: user.name),
    );
    if (!mounted) return;
    Go.back();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _getProfileCubit.close();
    _updateCubit.close();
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
              const InnerAppBar(showSearch: true),
              22.szH,
              Text(
                LocaleKeys.editProfileTitle,
                textAlign: TextAlign.center,
                style: context.textStyle.s16.medium.setMainTextColor,
              ),
              20.szH,
              Center(
                child: Stack(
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
                    Container(
                      width: 28.r,
                      height: 28.r,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 2),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.camera_alt_rounded,
                          size: 14.r,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              24.szH,
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  LocaleKeys.editProfileNameLabel,
                  style: context.textStyle.s12.medium.copyWith(
                    color: AppColors.greyDarkActive,
                  ),
                ),
              ),
              10.szH,
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(AppCircular.r12),
                  boxShadow: [AppColors.containerShadow],
                ),
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: TextField(
                  controller: _nameController,
                  textAlign: TextAlign.right,
                  style: context.textStyle.s14.medium.setMainTextColor,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 16.h),
                  ),
                ),
              ),
              const Spacer(),
              LoadingButton(
                title: LocaleKeys.editProfileSaveChanges,
                color: AppColors.main,
                borderRadius: AppCircular.r16,
                height: 52.h,
                onTap: _onSave,
              ),
              18.szH,
            ],
          ),
        ),
      ),
    );
  }
}
