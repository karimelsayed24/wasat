import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/assets.gen.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/inner_app_bar.dart';

part '../view/add_inquiry_screen.dart';
part '../view/private_inquiry_screen.dart';
part '../widgets/add_inquiry/add_inquiry_body.dart';
part '../widgets/add_inquiry/add_inquiry_app_bar.dart';
part '../widgets/add_inquiry/provider_type_field.dart';
part '../widgets/add_inquiry/inquiry_title_field.dart';
part '../widgets/add_inquiry/inquiry_description_field.dart';
part '../widgets/add_inquiry/attachments_field.dart';
part '../widgets/add_inquiry/providers_selector.dart';
part '../widgets/add_inquiry/inquiry_success_sheet.dart';
part '../widgets/add_inquiry/area_field.dart';
part '../widgets/add_inquiry/map_preview.dart';
part '../widgets/add_inquiry/submit_button.dart';

enum ProviderScope { nearest, all }
