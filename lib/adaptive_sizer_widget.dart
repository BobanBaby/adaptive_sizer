part of 'adaptive_sizer.dart';

/// Initializes [AdaptiveSizerConfig] automatically and rebuilds on
/// [MediaQuery] or layout changes (such as orientation or window resizing).
class AdaptiveSizer extends StatelessWidget {
  const AdaptiveSizer({
    super.key,
    required this.builder,
    this.designSize = const Size(375, 812),
    this.minScale = 0,
    this.maxScale = double.infinity,
    this.respectTextScaler = false,
  });

  /// Builds the wrapped widget tree after [AdaptiveSizerConfig] is initialized.
  final WidgetBuilder builder;

  /// Reference design dimensions used to compute scale ratios.
  final Size designSize;

  /// Lower bound for width and height scale ratios.
  final double minScale;

  /// Upper bound for width and height scale ratios.
  final double maxScale;

  /// Whether `.sp` should apply the platform's [TextScaler].
  final bool respectTextScaler;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, _) {
        AdaptiveSizerConfig.init(
          context,
          designWidth: designSize.width,
          designHeight: designSize.height,
          minScale: minScale,
          maxScale: maxScale,
          respectTextScaler: respectTextScaler,
        );
        return builder(context);
      },
    );
  }
}
