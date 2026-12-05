part of 'adaptive_sizer.dart';

/// Holds screen metrics and scale ratios computed from a reference design size.
class AdaptiveSizerConfig {
  AdaptiveSizerConfig._();

  static double _screenWidth = 0;
  static double _screenHeight = 0;
  static double _statusBarHeight = 0;
  static double _bottomBarHeight = 0;
  static double _safePaddingLeft = 0;
  static double _safePaddingRight = 0;
  static TextScaler _textScaler = TextScaler.noScaling;
  static bool _respectTextScaler = false;

  static double scaleRatioWidth = 1;
  static double scaleRatioHeight = 1;

  /// Initializes or updates scaling ratios from the current [MediaQuery].
  static void init(
    BuildContext context, {
    double? designWidth,
    double? designHeight,
    double minScale = 0,
    double maxScale = double.infinity,
    bool respectTextScaler = false,
  }) {
    assert(designWidth == null || designWidth > 0, 'designWidth must be > 0');
    assert(
      designHeight == null || designHeight > 0,
      'designHeight must be > 0',
    );
    assert(
      minScale >= 0 && minScale <= maxScale,
      'minScale must be >= 0 and <= maxScale',
    );

    final size = MediaQuery.sizeOf(context);
    final padding = MediaQuery.paddingOf(context);

    _screenWidth = size.width;
    _screenHeight = size.height;
    _statusBarHeight = padding.top;
    _bottomBarHeight = padding.bottom;
    _safePaddingLeft = padding.left;
    _safePaddingRight = padding.right;
    _textScaler = MediaQuery.textScalerOf(context);
    _respectTextScaler = respectTextScaler;

    scaleRatioWidth = designWidth != null
        ? (_screenWidth / designWidth).clamp(minScale, maxScale).toDouble()
        : 1;
    scaleRatioHeight = designHeight != null
        ? (_screenHeight / designHeight).clamp(minScale, maxScale).toDouble()
        : 1;
  }

  /// Scale factor used for fonts and radii, using the smaller axis ratio.
  static double get scaleText => min(scaleRatioWidth, scaleRatioHeight);

  static double getHeight(num height) => height * scaleRatioHeight;

  static double getWidth(num width) => width * scaleRatioWidth;

  static double getRadius(num radius) => radius * scaleText;

  static double getFontSize(num size) {
    final scaled = size * scaleText;
    return _respectTextScaler ? _textScaler.scale(scaled) : scaled;
  }

  static double get screenWidth => _screenWidth;

  static double get screenHeight => _screenHeight;

  static double get statusBarHeight => _statusBarHeight;

  static double get bottomBarHeight => _bottomBarHeight;

  static double get safePaddingLeft => _safePaddingLeft;

  static double get safePaddingRight => _safePaddingRight;

  static TextScaler get textScaler => _textScaler;

  /// True when screen width is under 600 logical pixels.
  static bool get isMobile => _screenWidth < 600;

  /// True when screen width is between 600 and 1023 logical pixels.
  static bool get isTablet => _screenWidth >= 600 && _screenWidth < 1024;

  /// True when screen width is 1024 logical pixels or wider.
  static bool get isDesktop => _screenWidth >= 1024;

  /// True when screen width is greater than screen height.
  static bool get isLandscape => _screenWidth > _screenHeight;

  @Deprecated('Use textScaler instead.')
  static double get textScaleFactor => _textScaler.scale(1.0);
}
