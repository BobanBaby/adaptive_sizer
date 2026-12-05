import 'package:adaptive_sizer/adaptive_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _wrapWithMediaQuery({
  required Size size,
  EdgeInsets padding = EdgeInsets.zero,
  TextScaler textScaler = TextScaler.noScaling,
  required Widget child,
}) {
  return MediaQuery(
    data: MediaQueryData(
      size: size,
      padding: padding,
      textScaler: textScaler,
    ),
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: child,
    ),
  );
}

void main() {
  group('AdaptiveSizerConfig', () {
    testWidgets('computes width, height, radius, and sp ratios accurately', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithMediaQuery(
          size: const Size(750, 1600),
          padding:
              const EdgeInsets.only(top: 24, bottom: 16, left: 4, right: 4),
          child: Builder(
            builder: (context) {
              AdaptiveSizerConfig.init(
                context,
                designWidth: 375,
                designHeight: 800,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(AdaptiveSizerConfig.scaleRatioWidth, 2.0);
      expect(AdaptiveSizerConfig.scaleRatioHeight, 2.0);
      expect(AdaptiveSizerConfig.scaleText, 2.0);
      expect(100.w, 200.0);
      expect(50.h, 100.0);
      expect(12.r, 24.0);
      expect(16.sp, 32.0);
      expect(0.5.sw, 375.0);
      expect(0.25.sh, 400.0);
      expect(AdaptiveSizerConfig.statusBarHeight, 24.0);
      expect(AdaptiveSizerConfig.bottomBarHeight, 16.0);
      expect(AdaptiveSizerConfig.safePaddingLeft, 4.0);
      expect(AdaptiveSizerConfig.safePaddingRight, 4.0);
    });

    testWidgets('resets ratio to 1 when design dimension is omitted', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithMediaQuery(
          size: const Size(750, 1600),
          child: Builder(
            builder: (context) {
              AdaptiveSizerConfig.init(
                context,
                designWidth: 375,
                designHeight: 800,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(AdaptiveSizerConfig.scaleRatioWidth, 2.0);

      await tester.pumpWidget(
        _wrapWithMediaQuery(
          size: const Size(750, 1600),
          child: Builder(
            builder: (context) {
              AdaptiveSizerConfig.init(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(AdaptiveSizerConfig.scaleRatioWidth, 1.0);
      expect(AdaptiveSizerConfig.scaleRatioHeight, 1.0);
    });

    testWidgets('clamps scale ratios with minScale and maxScale', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithMediaQuery(
          size: const Size(1500, 1600),
          child: Builder(
            builder: (context) {
              AdaptiveSizerConfig.init(
                context,
                designWidth: 375,
                designHeight: 800,
                minScale: 0.8,
                maxScale: 1.5,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(AdaptiveSizerConfig.scaleRatioWidth, 1.5);
      expect(AdaptiveSizerConfig.scaleRatioHeight, 1.5);
      expect(10.w, 15.0);
      expect(10.sp, 15.0);
    });

    testWidgets('respects TextScaler when respectTextScaler is true', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithMediaQuery(
          size: const Size(375, 800),
          textScaler: const TextScaler.linear(1.5),
          child: Builder(
            builder: (context) {
              AdaptiveSizerConfig.init(
                context,
                designWidth: 375,
                designHeight: 800,
                respectTextScaler: true,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(16.sp, 24.0);
    });
  });

  group('AdaptiveSizer widget & spacing helpers', () {
    testWidgets('initializes automatically and creates SizedBox helpers', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithMediaQuery(
          size: const Size(750, 1624),
          child: AdaptiveSizer(
            designSize: const Size(375, 812),
            builder: (context) {
              return Column(
                children: [
                  10.verticalSpace,
                  20.horizontalSpace,
                ],
              );
            },
          ),
        ),
      );

      final boxes = tester.widgetList<SizedBox>(find.byType(SizedBox)).toList();
      expect(boxes[0].height, 20.0);
      expect(boxes[1].width, 40.0);
    });

    testWidgets('reports breakpoints and orientation accurately', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithMediaQuery(
          size: const Size(800, 600),
          child: Builder(
            builder: (context) {
              AdaptiveSizerConfig.init(
                context,
                designWidth: 375,
                designHeight: 812,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(AdaptiveSizerConfig.isMobile, isFalse);
      expect(AdaptiveSizerConfig.isTablet, isTrue);
      expect(AdaptiveSizerConfig.isDesktop, isFalse);
      expect(AdaptiveSizerConfig.isLandscape, isTrue);
    });
  });
}
