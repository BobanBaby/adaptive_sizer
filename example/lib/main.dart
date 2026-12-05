import 'package:adaptive_sizer/adaptive_sizer.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveSizer(
      designSize: const Size(375, 812),
      minScale: 0.85,
      maxScale: 1.5,
      respectTextScaler: true,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.ltr,
          child: const DemoPage(),
        );
      },
    );
  }
}

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceLabel = AdaptiveSizerConfig.isMobile
        ? 'Mobile'
        : AdaptiveSizerConfig.isTablet
            ? 'Tablet'
            : 'Desktop';

    return ColoredBox(
      color: const Color(0xFFF5F7FA),
      child: Center(
        child: Container(
          width: 0.8.sw,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: const Color(0xFFE3F2FD),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Responsive Heading',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0D47A1),
                ),
              ),
              12.verticalSpace,
              Text(
                'Device: $deviceLabel',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF1E293B),
                ),
              ),
              16.verticalSpace,
              Container(
                width: 180.w,
                height: 44.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF1976D2),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  'Scaled Box',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFFFFFFFF),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
