part of '../imports/view_imports.dart';

class _PresenterTopActions extends StatelessWidget {
  const _PresenterTopActions();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            _CircleAction(
                icon: AppAssets.svg.appSvg.notification.svg(
                      color: AppColors.primary,
                    
                ),
                onTap: () {},
            ),
            8.szW,
            _CircleAction(icon: AppAssets.svg.appSvg.search.svg(
                  color: AppColors.primary,
            ), onTap: () {}, active: true),
           
            
          ],
        ),
        10.szH,
        Row(
          children: [
              Text(
                LocaleKeys.presentersTitle,
                style: context.textStyle.s16.bold,
              ),
            const Spacer(),
             GestureDetector(
                onTap: () => HomeParams.instance.updateNavValue(2),
             child:  AppAssets.svg.appSvg.map.svg(
                  color: AppColors.primary,),),
             8.szW,
            GestureDetector(
              onTap: () => FilterBottomSheet.show(context),
              behavior: HitTestBehavior.opaque,
              child: Icon(
                Icons.tune,
                size: 22.r,
                color: AppColors.primary,
              ),
            ),
            
           
          ],
        ),
      ],
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({
    required this.icon,
    required this.onTap,
    this.active = false,
  });

  final Widget icon;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 30.r,
        height: 30.r,
        padding: EdgeInsets.all(6.r),
        decoration: BoxDecoration(
          color: AppColors.grey1,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: icon,
      ),
    );
  }
}
