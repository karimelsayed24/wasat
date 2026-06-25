part of '../imports/view_imports.dart';

class _AddBookingBody extends StatelessWidget {
  const _AddBookingBody();

  @override
  Widget build(BuildContext context) {
    final providers = AddBookingProviderEntity.mockData;
    return Column(
      children: [
        _AddBookingHeader(
          onFilterTap: () => FilterBottomSheet.show(context),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
            itemCount: providers.length,
            separatorBuilder: (_, _) => 13.szH,
            itemBuilder: (_, i) =>
                _AddBookingProviderCard(provider: providers[i]),
          ),
        ),
      ],
    );
  }
}
