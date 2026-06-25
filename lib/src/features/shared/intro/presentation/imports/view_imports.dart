import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';

import '../../../../../../cubits/app_intro_cubit.dart';
import '../../../../../../models/app_intro_model.dart';
import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/assets.gen.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/language_switch_widget.dart';
import '../../../../../core/widgets/tools/bloc_builder/async_bloc_builder.dart';
import '../../../../shared/auth/presentation/imports/view_imports.dart';



export '../../../../../core/widgets/language_switch_widget.dart';

part '../screen/intro_screen.dart';
part '../widgets/onboarding_body.dart';
part '../widgets/onboarding_page_widget.dart';
