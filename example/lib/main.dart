import 'package:adaptive_sizer/adaptive_sizer.dart';
import 'package:flutter/material.dart';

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
        return const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: DemoPage(),
        );
      },
    );
  }
}

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adaptive Sizer Demo')),
      body: Center(
        child: Container(
          width: 0.8.sw,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Responsive Heading',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              12.verticalSpace,
              Text(
                'Device: ${AdaptiveSizerConfig.isMobile ? 'Mobile' : AdaptiveSizerConfig.isTablet ? 'Tablet' : 'Desktop'}',
                style: TextStyle(fontSize: 14.sp),
              ),
              16.verticalSpace,
              SizedBox(
                width: 180.w,
                height: 44.h,
                child: ElevatedButton(
                  onPressed: () {},
                  child:
                      Text('Scaled Button', style: TextStyle(fontSize: 14.sp)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
