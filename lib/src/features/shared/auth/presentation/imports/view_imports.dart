import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

import '../../../../../config/flavor/app_flavor.dart';
import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/assets.gen.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/helpers/image_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/brand/brand_hero.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/fields/text_fields/default_text_field.dart';
import '../../../../provider/pending_approval/presentation/screens/pending_approval_screen.dart';
import '../../../../shared/intro/presentation/imports/view_imports.dart';
import '../../../../user/home/presentation/imports/view_imports.dart';

part '../screens/login_screen.dart';
part '../screens/register_screen.dart';
part '../screens/forget_password_screen.dart';
part '../screens/otp_screen.dart';
part '../screens/reset_password_screen.dart';
part '../screens/terms_and_conditions_screen.dart';

part '../widgets/auth_avatar_picker.dart';
part '../widgets/provider_register_fields.dart';
part '../widgets/auth_header_widget.dart';
part '../widgets/auth_intro_widget.dart';
part '../widgets/auth_field_label.dart';
part '../widgets/auth_input_field.dart';
part '../widgets/auth_phone_field.dart';
part '../widgets/auth_segmented.dart';
part '../widgets/auth_password_field.dart';
part '../widgets/auth_terms_checkbox.dart';
part '../widgets/auth_bottom_actions.dart';
part '../widgets/otp_input_widget.dart';
part '../widgets/otp_timer_widget.dart';
part '../widgets/package_card_widget.dart';
part '../widgets/success_dialog_widget.dart';
part '../widgets/otp_mode.dart';
