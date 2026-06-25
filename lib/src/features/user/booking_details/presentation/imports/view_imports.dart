import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/flavor/app_flavor.dart';
import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/assets.gen.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/image_widgets/cached_image.dart';
import '../../../../../core/widgets/inner_app_bar.dart';
import '../../../../provider/create_offer/presentation/screens/create_offer_screen.dart';
import '../../../home_tabs/my_booking_tab/entity/booking_entity.dart';
import '../../../payment/presentation/imports/view_imports.dart' hide BookingEntity, BookingInvoice;

export '../../../home_tabs/my_booking_tab/entity/booking_entity.dart'
    show BookingEntity;

part '../view/booking_details_screen.dart';
part '../widgets/booking_details_body.dart';
part '../widgets/booking_details_header.dart';
part '../widgets/booking_details_info_card.dart';
part '../widgets/booking_status_banner.dart';
part '../widgets/booking_invoice_summary.dart';
part '../widgets/booking_cancel_sheet.dart';
