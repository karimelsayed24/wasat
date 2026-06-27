import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/image_widgets/cached_image.dart';
import '../../../home_tabs/service_presenter_tab/entity/presenter_entity.dart';
import '../../../service_presenter_profile/presentation/screens/service_presenter_profile_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<PresenterEntity> get _results {
    final q = _query.trim();
    if (q.isEmpty) return PresenterEntity.mock;
    return PresenterEntity.mock
        .where((p) =>
            p.name.tr().contains(q) || p.location.tr().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    final results = _results;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            12.szH,
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 18.w),
              child: _SearchHeader(
                controller: _controller,
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            16.szH,
            Expanded(
              child: results.isEmpty
                  ? const _EmptyResults()
                  : ListView.separated(
                      padding: EdgeInsetsDirectional.fromSTEB(18.w, 0, 18.w, 24.h),
                      itemCount: results.length,
                      separatorBuilder: (_, index) => 12.szH,
                      itemBuilder: (_, index) =>
                          _ProviderCard(presenter: results[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchHeader extends StatelessWidget {
  const _SearchHeader({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _SquareButton(
          icon: Icons.arrow_back_ios_new_rounded,
          onTap: () => Go.back(),
          background: AppColors.white,
          iconColor: AppColors.main,
          bordered: true,
        ),
        10.szW,
        Expanded(
          child: Container(
            height: 48.h,
            padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppCircular.r16),
              border: Border.all(color: AppColors.border),
              boxShadow: [AppColors.containerShadow],
            ),
            child: Row(
              children: [
                Icon(Icons.search_rounded, size: 20.r, color: AppColors.neutral400),
                8.szW,
                Expanded(
                  child: TextField(
                    controller: controller,
                    onChanged: onChanged,
                    textAlignVertical: TextAlignVertical.center,
                    style: context.textStyle.s13.regular.setMainTextColor,
                    cursorColor: AppColors.primary,
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      hintText: LocaleKeys.homeSearchHint.tr(),
                      hintStyle: context.textStyle.s13.regular.copyWith(
                        color: AppColors.neutral400,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        10.szW,
        _SquareButton(
          icon: Icons.tune_rounded,
          onTap: () {},
          background: AppColors.primary,
          iconColor: AppColors.white,
        ),
      ],
    );
  }
}

class _SquareButton extends StatelessWidget {
  const _SquareButton({
    required this.icon,
    required this.onTap,
    required this.background,
    required this.iconColor,
    this.bordered = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color background;
  final Color iconColor;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 48.r,
        height: 48.r,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          border: bordered ? Border.all(color: AppColors.border) : null,
          boxShadow: [AppColors.containerShadow],
        ),
        child: Center(
          child: Icon(icon, size: 20.r, color: iconColor),
        ),
      ),
    );
  }
}

class _ProviderCard extends StatelessWidget {
  const _ProviderCard({required this.presenter});

  final PresenterEntity presenter;

  void _openProfile() =>
      Go.to(ServicePresenterProfileScreen(presenter: presenter));

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppCircular.r16);
    return GestureDetector(
      onTap: _openProfile,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(AppPadding.pW12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: radius,
          border: Border.all(color: AppColors.border),
          boxShadow: [AppColors.containerShadow],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Avatar(imageUrl: presenter.imageUrl, radius: radius),
            12.szW,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          presenter.name.tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyle.s14.bold.setMainTextColor,
                        ),
                      ),
                      8.szW,
                      _RatingPill(rating: presenter.rating),
                    ],
                  ),
                  10.szH,
                  _MetaRow(
                    icon: Icons.access_time_rounded,
                    text:
                        '${LocaleKeys.presenterWorkingHoursShort.tr()} : ${presenter.workingHours}',
                  ),
                  8.szH,
                  _MetaRow(
                    icon: Icons.location_on_rounded,
                    text: presenter.location.tr(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.imageUrl, required this.radius});

  final String? imageUrl;
  final BorderRadius radius;

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null) {
      return Container(
        width: 68.w,
        height: 68.h,
        decoration: BoxDecoration(
          color: AppColors.primary50,
          borderRadius: radius,
        ),
        child: Center(
          child: Icon(
            Icons.storefront_rounded,
            size: 28.r,
            color: AppColors.primary,
          ),
        ),
      );
    }
    return CachedImage(
      url: imageUrl!,
      width: 68.w,
      height: 68.h,
      fit: BoxFit.cover,
      borderRadius: radius,
    );
  }
}

class _RatingPill extends StatelessWidget {
  const _RatingPill({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(AppCircular.r20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: 14.r, color: AppColors.warning),
          3.szW,
          Text(
            rating.toStringAsFixed(1),
            style: context.textStyle.s12.bold.copyWith(
              color: AppColors.primary700,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(5.r),
          decoration: BoxDecoration(
            color: AppColors.primary50,
            borderRadius: BorderRadius.circular(AppCircular.r8),
          ),
          child: Center(
            child: Icon(icon, size: 13.r, color: AppColors.primary),
          ),
        ),
        7.szW,
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyle.s11.regular.copyWith(
              color: AppColors.neutral600,
            ),
          ),
        ),
      ],
    );
  }
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 76.r,
            height: 76.r,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(AppCircular.r20),
            ),
            child: Center(
              child: Icon(
                Icons.search_off_rounded,
                size: 34.r,
                color: AppColors.primary,
              ),
            ),
          ),
          16.szH,
          Text(
            LocaleKeys.noDataFound.tr(),
            style: context.textStyle.s14.semiBold.copyWith(
              color: AppColors.neutral700,
            ),
          ),
        ],
      ),
    );
  }
}
