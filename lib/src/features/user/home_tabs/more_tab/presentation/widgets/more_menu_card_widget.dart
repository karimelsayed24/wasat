part of '../imports/view_imports.dart';

class MoreMenuCardWidget extends StatelessWidget {
  final MoreItemEntity menuItem;

  const MoreMenuCardWidget({super.key, required this.menuItem});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppMargin.mH4),
      padding: EdgeInsets.all(AppPadding.pW12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: AppMargin.mW10,
        children: [
          Container(
            width: AppSize.sW40,
            height: AppSize.sH40,
            decoration: BoxDecoration(
              color: AppColors.primary50,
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
              style: const TextStyle().setMainTextColor.s13.medium,
            ),
          ),
          if (menuItem.useSwitch) ...[
            const _SwitchNotifyWidget(),
          ] else ...[
            if (!menuItem.disableArrow) ...[
              Transform(
                alignment: Alignment.center,
                transform: context.isRight
                    ? Matrix4.rotationY(math.pi)
                    : Matrix4.rotationX(math.pi),
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: AppSize.sH14,
                  color: AppColors.greyDark,
                ),
              ),
            ],
          ],
        ],
      ),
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
