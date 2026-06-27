part of '../imports/view_imports.dart';

/// A grouped white card holding a list of [MoreItemEntity] rows
/// separated by subtle dividers.
class MoreMenuCardWidget extends StatelessWidget {
  final List<MoreItemEntity> items;

  const MoreMenuCardWidget({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.pW12,
        vertical: AppPadding.pH4,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            _MoreMenuRow(menuItem: items[i]),
            if (i != items.length - 1)
              Divider(
                height: AppSize.sH1,
                thickness: AppSize.sH1,
                color: AppColors.border,
              ),
          ],
        ],
      ),
    );
  }
}

class _MoreMenuRow extends StatelessWidget {
  final MoreItemEntity menuItem;

  const _MoreMenuRow({required this.menuItem});

  @override
  Widget build(BuildContext context) {
    final bool danger = menuItem.isDanger;
    final Color tileColor =
        danger ? AppColors.errorBackground : AppColors.primary50;
    final Color titleColor = danger ? AppColors.error : AppColors.main;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: AppMargin.mW10,
      children: [
        Container(
          width: AppSize.sW40,
          height: AppSize.sH40,
          decoration: BoxDecoration(
            color: tileColor,
            borderRadius: BorderRadius.circular(AppCircular.r12),
          ),
          child: Center(
            child: SizedBox(
              width: 20.w,
              height: 20.h,
              child: menuItem.icon,
            ),
          ),
        ),
        Expanded(
          child: Text(
            menuItem.title,
            style: const TextStyle().s13.medium.copyWith(color: titleColor),
          ),
        ),
        if (menuItem.useSwitch) ...[
          const _SwitchNotifyWidget(),
        ] else if (!menuItem.disableArrow) ...[
          Transform(
            alignment: Alignment.center,
            transform: context.isRight
                ? Matrix4.rotationY(math.pi)
                : Matrix4.rotationX(math.pi),
            child: Icon(
              Icons.arrow_back_ios_rounded,
              size: AppSize.sH14,
              color: danger ? AppColors.error : AppColors.greyDark,
            ),
          ),
        ],
      ],
    ).paddingSymmetric(
      horizontal: AppPadding.pW2,
      vertical: AppPadding.pH8,
    ).onClick(onTap: menuItem.onTap);
  }
}

class _SwitchNotifyWidget extends StatefulWidget {
  const _SwitchNotifyWidget();

  @override
  State<_SwitchNotifyWidget> createState() => _SwitchNotifyWidgetState();
}

class _SwitchNotifyWidgetState extends State<_SwitchNotifyWidget> {
  final ValueNotifier<bool> switchNotifier = ValueNotifier<bool>(
    UserCubit.instance.user.allowNotify,
  );

  @override
  void dispose() {
    switchNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotifiyCubit(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<NotifiyCubit>();
          return ValueListenableBuilder(
            valueListenable: switchNotifier,
            builder: (context, value, child) {
              return BlocBuilder<NotifiyCubit, AsyncState<BaseModel?>>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(
                      child: LoadingIndicator(color: AppColors.main),
                    );
                  } else {
                    return Switch(
                      value: value,
                      onChanged: (value) async {
                        switchNotifier.value = value;
                        await cubit.switchNotifiy(switchNotifier);
                      },
                    );
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
