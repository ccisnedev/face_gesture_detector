/// Image quality metrics computed on the native side.
///
/// Brightness is derived from the Y channel (0.0 = black, 1.0 = white;
/// optimal range: 0.3–0.7). Sharpness is based on Laplacian variance
/// (values > 100 are generally acceptable for capture).
class ImageQualityMetrics {
  /// Mean luma of the whole frame.
  final double brightness;

  /// Mean luma inside the face box (0..1), measured on the same region as
  /// [sharpness]. `null` when there is no face in the frame or the native
  /// side does not report it. For identity capture this is the metric that
  /// matters: a lit face on a dark background (or the reverse) is judged
  /// wrongly by [brightness].
  final double? faceBrightness;

  final double sharpness;

  const ImageQualityMetrics({
    required this.brightness,
    this.faceBrightness,
    required this.sharpness,
  });
}
