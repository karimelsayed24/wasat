part of '../imports/view_imports.dart';

class _OffersBody extends StatelessWidget {
  const _OffersBody();

  @override
  Widget build(BuildContext context) {
    final offers = OfferEntity.mockData;
    return 
     Padding(
          padding: EdgeInsets.fromLTRB(28.w, 24.h, 28.w, 24.h),
          child:Column(
      children: [
        // const _OffersAppBar(),
        InnerAppBar(
            title:    LocaleKeys.offersTitle,
            showSearch: true,
          
        ),
        18.szH,
        Expanded(
          child: ListView.separated(
          
            itemCount: offers.length,
            separatorBuilder: (_, _) => 14.szH,
            itemBuilder: (_, i) => _OfferCard(item: offers[i]),
          ),
        ),
      ],
    )
    );
  }
}
