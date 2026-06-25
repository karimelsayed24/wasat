part of '../imports/view_imports.dart';

class _ChatListBody extends StatelessWidget {
  const _ChatListBody();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _ChatListAppBar(),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(28.w, 27.h, 28.w, 24.h),
            itemCount: 6,
            separatorBuilder: (_, _) => SizedBox(height: 11.h),
            itemBuilder: (_, _) => _ChatListItem(
              name: LocaleKeys.chatSampleName,
              orderNumber: LocaleKeys.chatSampleOrder,
              time: LocaleKeys.chatSampleTime,
              onTap: () => Go.to(const ChatScreen()),
            ),
          ),
        ),
      ],
    );
  }
}
