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
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/image_widgets/cached_image.dart';
import '../../../../../core/widgets/inner_app_bar.dart';
import '../../../home/entity/home_params.dart';
import '../../../home_tabs/my_booking_tab/entity/booking_entity.dart';

export '../../../home_tabs/my_booking_tab/entity/booking_entity.dart'
    show BookingEntity, BookingInvoice;

part '../view/payment_screen.dart';
part '../view/invoice_screen.dart';
part '../widgets/booking_provider_summary_card.dart';
part '../widgets/payment_invoice_card.dart';
part '../widgets/payment_amount_card.dart';
part '../widgets/payment_method_section.dart';
part '../widgets/payment_warning_banner.dart';
part '../widgets/payment_pay_button.dart';
part '../widgets/invoice_success_header.dart';
part '../widgets/invoice_actions.dart';
