enum MediaType { image, audio, video }

class MediaContent {
  final MediaType type;
  final String assetPath;

  // 👇 optional per-media sizing
  final double? height;

  const MediaContent({
    required this.type,
    required this.assetPath,
    this.height,
  });
}
