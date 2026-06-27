import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../config/flavor/app_flavor.dart';
import '../../../../../../config/language/locale_keys.g.dart';
import '../../../../../../config/res/config_imports.dart';
import '../../../../../../core/extensions/context_extension.dart';
import '../../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../../core/navigation/navigator.dart';
import '../../../../../../core/widgets/image_widgets/cached_image.dart';
import '../../../../booking_details/presentation/imports/view_imports.dart';
import '../../../../home/entity/home_params.dart';
import '../../../../service_presenter_profile/presentation/screens/service_presenter_profile_screen.dart';
import '../../../my_booking_tab/entity/booking_entity.dart';
import '../../../my_booking_tab/entity/orders_store.dart';
import '../../../service_presenter_tab/entity/presenter_entity.dart';
import '../../entity/home_category_entity.dart';
import '../widgets/home_header_widget.dart';

part '../view/home_tab_view.dart';
part '../widgets/home_tab_body.dart';
part '../widgets/home_hero_offer_widget.dart';
part '../widgets/home_categories_section.dart';
part '../widgets/home_top_providers_section.dart';
part '../widgets/home_provider_requests_section.dart';
