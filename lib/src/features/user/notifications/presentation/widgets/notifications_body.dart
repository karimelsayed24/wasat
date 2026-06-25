part of '../imports/view_imports.dart';

class _NotificationsBody extends StatefulWidget {
  const _NotificationsBody();

  @override
  State<_NotificationsBody> createState() => _NotificationsBodyState();
}

class _NotificationsBodyState extends State<_NotificationsBody> {
  late List<NotificationItemEntity> _items = NotificationItemEntity.mockData;

  Future<void> _deleteOne(NotificationItemEntity item) async {
    final confirmed = await showNotificationDeleteConfirmDialog(
      context,
      deleteAll: false,
    );
    if (confirmed != true || !mounted) return;
    setState(() => _items.removeWhere((e) => e.id == item.id));
    if (!mounted) return;
    await showNotificationDeletedDialog(context, deleteAll: false);
  }

  Future<void> _deleteAll() async {
    final confirmed = await showNotificationDeleteConfirmDialog(
      context,
      deleteAll: true,
    );
    if (confirmed != true || !mounted) return;
    setState(() => _items = []);
    if (!mounted) return;
    await showNotificationDeletedDialog(context, deleteAll: true);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _NotificationsAppBar(
          onDeleteAll: _items.isEmpty ? null : _deleteAll,
        ),
        SizedBox(height: 20.h),
        Expanded(
          child: _items.isEmpty
              ? const _NotificationsEmptyState()
              : ListView.separated(
                  padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
                  itemCount: _items.length,
                  separatorBuilder: (_, _) => SizedBox(height: 10.h),
                  itemBuilder: (_, i) {
                    final item = _items[i];
                    return _NotificationCard(
                      title: item.title,
                      description: item.description,
                      date: item.date,
                      onDelete: () => _deleteOne(item),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
