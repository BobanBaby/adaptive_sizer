## 0.1.1

* Replace `package:flutter/material.dart` with `package:flutter/widgets.dart` for Flutter 3.47+ compatibility and non-Material app support.
* Upgrade `flutter_lints` to `^6.0.0`.

## 0.1.0

* Upgrade to Dart 3 (`>=3.0.0 <4.0.0`) and Flutter `>=3.16.0` (`TextScaler` support).
* Add `AdaptiveSizer` wrapper widget for automatic initialization and rebuilds on resize/orientation changes.
* Add `minScale`, `maxScale`, and `respectTextScaler` options to `AdaptiveSizerConfig.init`.
* Add `.sw`, `.sh`, `.verticalSpace`, and `.horizontalSpace` extensions.
* Add responsive breakpoint helpers (`isMobile`, `isTablet`, `isDesktop`, `isLandscape`).
* Fix `LateInitializationError` risk, stale scale ratios on re-init, and redundant `MediaQuery.of` calls.
* Add unit/widget tests, `example/` app, GitHub Actions CI, and `flutter_lints`.

## 0.0.4

* Rename of function SizeConfig to AdaptiveSizerConfig and improved import using `part`.

## 0.0.3

* Readme updated with clear instruction about importing packages.

## 0.0.2

* Updated documents and license.

## 0.0.1

* Initial release.
