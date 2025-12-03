import 'package:flutter/material.dart';
import 'package:palette_generator_master/palette_generator_master.dart';

// Defines a service class for generating and caching palettes
class PaletteService {
  // In-memory cache storing generated color lists by key
  static final Map<String, Color> _cache = {};

  // Generates a gradient from an image
  static Future<Color> generateGradientFromImage(
    ImageProvider image, {
    // Key to store/retrieve result in cache
    required String cacheKey,
  }) async {
    if (_cache.containsKey(cacheKey)) {
      // If result already cached for this key Return the cached Color immediately
      return _cache[cacheKey]!;
    }

    final palette = await PaletteGeneratorMaster.fromImageProvider(
      enableCaching: true,
      colorSpace: ColorSpace.hsv,
      generateHarmony: true,
      image,
      size: const Size(80, 80),
    );

    final HSLColor c1 = HSLColor.fromColor(
      palette.dominantColor?.color ?? Colors.transparent,
    );

    final Color result = c1.toColor();
    _cache[cacheKey] = result;

    return result;
  }

  // Convenience method to check if cache has a key
  static bool has(String key) => _cache.containsKey(key);
  // Convenience method to retrieve a cached color (nullable)
  static Color? get(String key) => _cache[key];
}
