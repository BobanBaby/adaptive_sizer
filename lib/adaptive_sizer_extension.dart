part of 'adaptive_sizer.dart';

/// Extension methods on [num] for responsive sizing and spacing.
extension AdaptiveSizerExt on num {
  /// Scales the value relative to `designHeight`.
  double get h => AdaptiveSizerConfig.getHeight(this);

  /// Scales the value relative to `designWidth`.
  double get w => AdaptiveSizerConfig.getWidth(this);

  /// Scales font size using the minimum of width and height scale ratios.
  double get sp => AdaptiveSizerConfig.getFontSize(this);

  /// Scales radius using the minimum of width and height scale ratios.
  double get r => AdaptiveSizerConfig.getRadius(this);

  /// Fraction of the current screen width (e.g., `0.5.sw` is 50% width).
  double get sw => this * AdaptiveSizerConfig.screenWidth;

  /// Fraction of the current screen height (e.g., `0.5.sh` is 50% height).
  double get sh => this * AdaptiveSizerConfig.screenHeight;

  /// Vertical [SizedBox] with height scaled via `.h`.
  SizedBox get verticalSpace => SizedBox(height: h);

  /// Horizontal [SizedBox] with width scaled via `.w`.
  SizedBox get horizontalSpace => SizedBox(width: w);
}
