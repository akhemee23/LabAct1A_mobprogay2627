import 'package:material_ui/material_ui.dart';

import '../constants.dart';

/// Shows an image from either a local asset path or a network URL.
///
/// - `http://` / `https://` values are loaded with [Image.network].
/// - Any other non-empty value is treated as an asset path.
/// - An empty value, or an image that fails to load, shows [fallback]
///   (a grey box with an icon by default) instead of crashing.
class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.source,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.image_not_supported_outlined,
    this.fallback,
  });

  final String source;
  final double? width, height;
  final BoxFit fit;
  final IconData fallbackIcon;
  final Widget? fallback;

  static bool isNetwork(String source) =>
      source.startsWith('http://') || source.startsWith('https://');

  Widget _fallback() =>
      fallback ??
      Container(
        width: width,
        height: height,
        color: Colors.grey[300],
        alignment: Alignment.center,
        child: Icon(fallbackIcon, color: Colors.grey[600]),
      );

  @override
  Widget build(BuildContext context) {
    final value = source.trim();
    if (value.isEmpty) return _fallback();

    if (isNetwork(value)) {
      return Image.network(
        value,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, _, _) => _fallback(),
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            width: width,
            height: height,
            color: Colors.grey[200],
            alignment: Alignment.center,
            child: const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
      );
    }

    return Image.asset(
      value,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, _, _) => _fallback(),
    );
  }
}

/// Circular profile picture built on [AppImage], so it also accepts
/// asset paths, URLs or an empty string (falls back to a person icon).
class AppAvatar extends StatelessWidget {
  const AppAvatar({super.key, required this.source, this.radius = 20});

  final String source;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final size = radius * 2;
    return ClipOval(
      child: AppImage(
        source: source,
        width: size,
        height: size,
        fallback: Container(
          width: size,
          height: size,
          color: FB_LIGHT_PRIMARY,
          alignment: Alignment.center,
          child: Icon(Icons.person, color: Colors.white, size: radius * 1.2),
        ),
      ),
    );
  }
}
