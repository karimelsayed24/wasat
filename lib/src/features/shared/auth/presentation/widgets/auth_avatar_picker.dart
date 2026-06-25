part of '../imports/view_imports.dart';

/// Circular avatar picker shown at the top of the register form.
class _AuthAvatarPicker extends StatelessWidget {
  const _AuthAvatarPicker({required this.file, required this.onPick});

  final File? file;
  final ValueChanged<File> onPick;

  Future<void> _pick() async {
    final picked = await ImageHelper.getImageFromCameraOrDevice();
    if (picked != null) onPick(picked);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: _pick,
          behavior: HitTestBehavior.opaque,
          child: SizedBox(
            width: 104.r,
            height: 104.r,
            child: Stack(
              children: [
                Container(
                  width: 104.r,
                  height: 104.r,
                  decoration: BoxDecoration(
                    color: AppColors.primary50,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary100, width: 2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: file != null
                      ? Image.file(file!, fit: BoxFit.cover)
                      : Icon(
                          Icons.person_rounded,
                          size: 48.r,
                          color: AppColors.primary300,
                        ),
                ),
                PositionedDirectional(
                  bottom: 0,
                  end: 0,
                  child: Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 2),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.camera_alt_rounded,
                        size: 16.r,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        8.szH,
        Text(
          LocaleKeys.authAddPhoto,
          style: context.textStyle.s12.medium.setHintColor,
        ),
      ],
    );
  }
}
