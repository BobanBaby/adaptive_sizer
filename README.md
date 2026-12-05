# Adaptive Sizer

A lightweight Flutter package to scale UI dimensions, fonts, and radii based on the ratio between your reference design size and the current device screen.

## Contents

- [Getting Started](#getting-started)
- [Basic Usage](#basic-usage)
- [Extensions](#extensions)
- [Scaling Options & Accessibility](#scaling-options--accessibility)
- [Community Support](#community-support)

## Getting Started

Add `adaptive_sizer` to your `pubspec.yaml`:

```yaml
dependencies:
  adaptive_sizer: ^0.1.0
```

Import the package:

```dart
import 'package:adaptive_sizer/adaptive_sizer.dart';
```

## Basic Usage

Wrap your app with `AdaptiveSizer` so scaling updates automatically on orientation changes and window resizing:

```dart
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveSizer(
      designSize: const Size(375, 812),
      builder: (context) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Demo',
          home: const HomePage(title: 'Demo'),
        );
      },
    );
  }
}
```

Alternatively, you can initialize manually inside a `build` method:

```dart
AdaptiveSizerConfig.init(
  context,
  designWidth: 375,
  designHeight: 812,
);
```

## Extensions

| Extension | Description | Example |
| :--- | :--- | :--- |
| `.w` | Width scaled by `designWidth` | `100.w` |
| `.h` | Height scaled by `designHeight` | `50.h` |
| `.sp` | Font size scaled by `min(scaleRatioWidth, scaleRatioHeight)` | `16.sp` |
| `.r` | Radius scaled by `min(scaleRatioWidth, scaleRatioHeight)` | `12.r` |
| `.sw` | Fraction of current screen width | `0.5.sw` |
| `.sh` | Fraction of current screen height | `0.25.sh` |
| `.verticalSpace` | `SizedBox(height: n.h)` | `16.verticalSpace` |
| `.horizontalSpace` | `SizedBox(width: n.w)` | `12.horizontalSpace` |

## Scaling Options & Accessibility

- **Clamp scaling on tablets/desktop**: Pass `minScale` and `maxScale` to `AdaptiveSizer` or `AdaptiveSizerConfig.init(...)` to prevent oversized UI on wide screens.
- **Respect system font scaling**: Pass `respectTextScaler: true` so `.sp` honors the user's accessibility text scale settings.
- **Lock system font scaling**: If you want `MediaQuery` text scaling disabled app-wide:

```dart
MaterialApp(
  builder: (context, child) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: child ?? const SizedBox.shrink(),
    );
  },
  home: const HomePage(title: 'Demo'),
);
```

## Community Support

If you have any suggestions or issues, feel free to open an [issue](https://github.com/BobanBaby/adaptive_sizer/issues).

If you would like to contribute, feel free to create a [PR](https://github.com/BobanBaby/adaptive_sizer/pulls).
