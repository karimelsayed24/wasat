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
import '../../../../add_booking/presentation/imports/view_imports.dart';
import '../../../../booking_details/presentation/imports/view_imports.dart';
import '../../../../filter/presentation/widgets/filter_bottom_sheet.dart';
import '../../../../home/entity/home_params.dart';
import '../../entity/booking_entity.dart';

part '../view/my_booking_tab_view.dart';
part '../widgets/my_booking_tab_body.dart';
part '../widgets/my_booking_header.dart';
part '../widgets/my_booking_tab_chips.dart';
part '../widgets/my_booking_card.dart';
part '../widgets/my_booking_add_fab.dart';
part '../widgets/my_booking_completed_subtabs.dart';
