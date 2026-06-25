part of '../imports/view_imports.dart';

class _InquiriesBody extends StatelessWidget {
  const _InquiriesBody();

  @override
  Widget build(BuildContext context) {
    final inquiries = InquiryEntity.mockData;
    return Stack(
      children: [
        Column(
          children: [
            const _InquiriesAppBar(),
            18.szH,
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(18.w, 0, 18.w, 100.h),
                itemCount: inquiries.length,
                separatorBuilder: (_, _) => 12.szH,
                itemBuilder: (_, i) => _InquiryCard(item: inquiries[i]),
              ),
            ),
          ],
        ),
        PositionedDirectional(
          bottom: 20.h,
          end: 18.w,
          child: const _InquiryAddButton(),
        ),
      ],
    );
  }
}
