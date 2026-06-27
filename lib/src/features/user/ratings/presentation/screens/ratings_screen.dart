import 'package:flutter/material.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/widgets/scaffolds/default_scaffold.dart';

/// Standalone "My Ratings" screen — shows the ratings other people gave the
/// current user. Reachable from both flavors (user & provider).
class RatingsScreen extends StatelessWidget {
  const RatingsScreen({super.key});

  // Static sample data — reviewer names are plain user data (Arabic strings
  // are OK here); comments reuse existing LocaleKeys; dates are sample strings.
  static final List<_RatingSample> _reviews = [
    _RatingSample(
      name: 'سارة منصور',
      stars: 5,
      comment: LocaleKeys.profileReviewHighQuality,
      date: 'منذ أسبوع',
    ),
    _RatingSample(
      name: 'ليلى سمير',
      stars: 5,
      comment: LocaleKeys.profileReviewAmazing,
      date: 'منذ شهر',
    ),
    _RatingSample(
      name: 'أحمد رفعت',
      stars: 4,
      comment: LocaleKeys.profileReviewWonderful,
      date: 'منذ شهرين',
    ),
  ];

  // Distribution per star level (5 → 1) — proportional fill widths.
  static const List<_Distribution> _distribution = [
    _Distribution(level: 5, fraction: 0.80),
    _Distribution(level: 4, fraction: 0.55),
    _Distribution(level: 3, fraction: 0.25),
    _Distribution(level: 2, fraction: 0.12),
    _Distribution(level: 1, fraction: 0.05),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultScaffold(
      title: LocaleKeys.ratingsMyRatings,
      body: _reviews.isEmpty
          ? const _RatingsEmptyView()
          : ListView(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: AppPadding.pW16,
                vertical: AppPadding.pH16,
              ),
              children: [
                const _SummaryCard(
                  average: 4.8,
                  count: 23,
                  distribution: _distribution,
                ),
                16.szH,
                Text(
                  LocaleKeys.ratingsCustomersOpinions,
                  style: context.textStyle.s16.bold.setColor(AppColors.main),
                ),
                12.szH,
                ...List.generate(
                  _reviews.length,
                  (i) => Padding(
                    padding: EdgeInsetsDirectional.only(bottom: AppSize.sH12),
                    child: _ReviewCard(review: _reviews[i]),
                  ),
                ),
              ],
            ),
    );
  }
}

/// Card showing the big average rating, stars, total count, and the
/// per-level distribution bars.
class _SummaryCard extends StatelessWidget {
  final double average;
  final int count;
  final List<_Distribution> distribution;

  const _SummaryCard({
    required this.average,
    required this.count,
    required this.distribution,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppPadding.pW16,
        vertical: AppPadding.pH16,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // START side (physical right): average + stars + count.
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                average.toString(),
                style: context.textStyle.s40.bold.setColor(AppColors.main),
              ),
              AppSize.sH4.szH,
              const _StarRow(stars: 5),
              AppSize.sH8.szH,
              Text(
                '$count ${LocaleKeys.ratingsCountLabel}',
                style: context.textStyle.s12.regular
                    .setColor(AppColors.neutral600),
              ),
            ],
          ),
          AppSize.sW20.szW,
          // END side (physical left): vertical list of distribution bars.
          Expanded(
            child: Column(
              children: List.generate(
                distribution.length,
                (i) => Padding(
                  padding: EdgeInsetsDirectional.only(
                    bottom: i == distribution.length - 1 ? 0 : AppSize.sH8,
                  ),
                  child: _DistributionBar(data: distribution[i]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A single distribution row: a rounded track with a gold proportional fill
/// and the star level number at the END.
class _DistributionBar extends StatelessWidget {
  final _Distribution data;

  const _DistributionBar({required this.data});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppCircular.r8),
            child: Container(
              height: AppSize.sH8,
              color: AppColors.grey1,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: data.fraction,
                  child: Container(color: AppColors.warning),
                ),
              ),
            ),
          ),
        ),
        AppSize.sW8.szW,
        Text(
          data.level.toString(),
          style:
              context.textStyle.s12.regular.setColor(AppColors.neutral600),
        ),
      ],
    );
  }
}

/// A single review entry: avatar, name, stars, comment and date.
class _ReviewCard extends StatelessWidget {
  final _RatingSample review;

  const _ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppPadding.pW16,
        vertical: AppPadding.pH16,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppSize.sH44,
                height: AppSize.sH44,
                decoration: const BoxDecoration(
                  color: AppColors.neutral50,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    review.name.characters.first,
                    style: context.textStyle.s16.bold
                        .setColor(AppColors.neutral600),
                  ),
                ),
              ),
              AppSize.sW10.szW,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.name,
                      style: context.textStyle.s14.semiBold
                          .setColor(AppColors.main),
                    ),
                    AppSize.sH2.szH,
                    Text(
                      review.date,
                      style: context.textStyle.s11.regular
                          .setColor(AppColors.neutral400),
                    ),
                  ],
                ),
              ),
              _StarRow(stars: review.stars),
            ],
          ),
          AppSize.sH10.szH,
          Text(
            review.comment,
            style: context.textStyle.s13.regular
                .setColor(AppColors.neutral600)
                .copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}

/// Compact star row used inside review cards and the summary card.
class _StarRow extends StatelessWidget {
  final int stars;

  const _StarRow({required this.stars});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
        (i) => Icon(
          Icons.star_rounded,
          size: AppSize.sH16,
          color: i < stars ? AppColors.warning : AppColors.neutral400,
        ),
      ),
    );
  }
}

/// Fallback view rendered when there are no ratings yet.
class _RatingsEmptyView extends StatelessWidget {
  const _RatingsEmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: AppPadding.pW20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppSize.sH70,
              height: AppSize.sH70,
              decoration: const BoxDecoration(
                color: AppColors.neutral50,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.star_outline_rounded,
                  size: AppSize.sH35,
                  color: AppColors.neutral600,
                ),
              ),
            ),
            AppSize.sH16.szH,
            Text(
              LocaleKeys.ratingsEmpty,
              textAlign: TextAlign.center,
              style:
                  context.textStyle.s14.medium.setColor(AppColors.neutral600),
            ),
          ],
        ),
      ),
    );
  }
}

/// Lightweight value holder for static sample data.
class _RatingSample {
  final String name;
  final int stars;

  /// Localization key (one of the existing `profileReview*` keys).
  final String comment;
  final String date;

  const _RatingSample({
    required this.name,
    required this.stars,
    required this.comment,
    required this.date,
  });
}

/// Per star-level distribution data for the summary bars.
class _Distribution {
  final int level;
  final double fraction;

  const _Distribution({required this.level, required this.fraction});
}
