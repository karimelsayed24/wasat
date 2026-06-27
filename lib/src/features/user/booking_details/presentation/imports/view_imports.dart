import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/flavor/app_flavor.dart';
import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/image_widgets/cached_image.dart';
import '../../../../../core/widgets/scaffolds/default_scaffold.dart';
import '../../../../provider/create_offer/presentation/screens/create_offer_screen.dart';
import '../../../contracts/presentation/screens/contract_review_screen.dart';
import '../../../home_tabs/my_booking_tab/entity/booking_entity.dart';
import '../../../home_tabs/my_booking_tab/entity/orders_store.dart';
import '../../../price_offer/presentation/screens/escrow_payment_screen.dart';

export '../../../home_tabs/my_booking_tab/entity/booking_entity.dart'
    show BookingEntity;

part '../view/booking_details_screen.dart';
part '../widgets/booking_cancel_sheet.dart';
part '../widgets/booking_details_body.dart';
part '../widgets/booking_details_header.dart';
part '../widgets/order_milestones.dart';
