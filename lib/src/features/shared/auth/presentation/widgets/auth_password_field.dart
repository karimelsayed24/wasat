part of '../imports/view_imports.dart';

class _AuthPasswordField extends StatefulWidget {
  const _AuthPasswordField({this.label, this.controller});

  final String? label;
  final TextEditingController? controller;

  @override
  State<_AuthPasswordField> createState() => _AuthPasswordFieldState();
}

class _AuthPasswordFieldState extends State<_AuthPasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _AuthFieldLabel(widget.label ?? LocaleKeys.authPasswordLabel),
        12.szH,
        Container(
          decoration: BoxDecoration(
            color: AppColors.greyLight,
            borderRadius: BorderRadius.circular(16.r),
          ),
          padding: EdgeInsetsDirectional.only(start: 12.w, end: 12.w),
          child: Row(
            children: [
              
              10.szW,
              Expanded(
                child: TextFormField(
                  controller: widget.controller,
                  obscureText: _obscure,
                  obscuringCharacter: '*',
                  textAlign: TextAlign.right,
                  style: context.textStyle.s14.regular,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: "########",
                    hintStyle: context.textStyle.s14.regular.copyWith(
                      color: const Color(0xFF97999B),
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                  ),
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() => _obscure = !_obscure),
                child:AppAssets.svg.appSvg.eye.svg(
                 
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
