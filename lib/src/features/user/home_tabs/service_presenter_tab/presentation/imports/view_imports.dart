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
import '../../../../filter/presentation/widgets/filter_bottom_sheet.dart';
import '../../../../home/entity/home_params.dart';
import '../../../../service_presenter_profile/presentation/screens/service_presenter_profile_screen.dart';
import '../../entity/presenter_entity.dart';

part '../view/service_presenter_tab_view.dart';
part '../widgets/presenter_tab_body.dart';
part '../widgets/presenter_tabs_bar.dart';
part '../widgets/presenter_list_card.dart';
part '../widgets/presenter_top_actions.dart';
