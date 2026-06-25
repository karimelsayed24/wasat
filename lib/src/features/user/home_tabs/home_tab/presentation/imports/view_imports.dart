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
import '../../../../../../core/widgets/image_widgets/cached_image.dart';
import '../../../../appointment/presentation/screens/appointment_screen.dart';
import '../../../../home/entity/home_params.dart';
import '../../../../inquiries/presentation/imports/view_imports.dart';
import '../../../../offers/presentation/imports/view_imports.dart';
import '../../entity/home_category_entity.dart';
import '../widgets/home_header_widget.dart';

part '../view/home_tab_view.dart';
part '../widgets/home_tab_body.dart';
part '../widgets/home_hero_offer_widget.dart';
part '../widgets/home_stats_section.dart';
part '../widgets/home_discover_button.dart';
part '../widgets/home_categories_section.dart';
