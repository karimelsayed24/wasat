import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:injectable/injectable.dart';

import '../../../../config/language/locale_keys.g.dart';
import '../../../../config/res/assets.gen.dart';
import '../../../../config/res/config_imports.dart';
import '../../../../core/extensions/context_extension.dart';
import '../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../core/extensions/text_style_extensions.dart';
import '../../../../core/navigation/navigator.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/shared/cubits/base_url/base_url_cubit.dart';
import '../../../../core/shared/cubits/user_cubit/user_cubit.dart';
import '../../../../core/widgets/buttons/loading_button.dart';
import '../../../user/home/presentation/imports/view_imports.dart';
import '../../intro/presentation/imports/view_imports.dart';

part '../cubit/splash_state.dart';
part '../cubit/splash_cubit.dart';
part '../screens/splash_screen.dart';
part '../widgets/splash_body.dart';
