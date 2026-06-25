part of '../../imports/add_inquiry_imports.dart';

class _MapPreview extends StatelessWidget {
  const _MapPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 118.h,
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        border: Border.all(color: const Color(0xFFD9D9D9), width: 1),
        borderRadius: BorderRadius.circular(16.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          CustomPaint(
            size: Size.infinite,
            painter: _MapGridPainter(),
          ),
          PositionedDirectional(
            top: 35.h,
            start: 140.w,
            child: Icon(
              Icons.place_rounded,
              size: 30.r,
              color: AppColors.primary300,
            ),
          ),
          PositionedDirectional(
            bottom: 8.h,
            end: 10.w,
            child: Text(
              'COUNTRY\nCLUB PARK',
              textAlign: TextAlign.end,
              style: context.textStyle.s10.medium.copyWith(
                color: const Color(0xFF645635),
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE2E2E2)
      ..strokeWidth = 1;
    const step = 18.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
