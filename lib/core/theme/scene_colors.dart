/// The colors a scene can have, as 0xRRGGBB pairs: where its gradient starts
/// and where it ends.
abstract final class SceneColors {
  static const int violet = 0x8B5CF6;
  static const int blue = 0x3B82F6;
  static const int green = 0x10B981;
  static const int pink = 0xEC4899;
  static const int slate = 0x64748B;

  static const List<(int, int)> presets = [
    (violet, 0xD946EF),
    (blue, 0x06B6D4),
    (green, 0x14B8A6),
    (0xF97316, 0xF59E0B),
    (pink, 0xF43F5E),
    (0xEAB308, 0xFACC15),
    (0x6366F1, 0x818CF8),
    (0x0891B2, 0x22D3EE),
    (0x65A30D, 0xA3E635),
    (0xFB7185, 0xFDBA74),
    (0x92400E, 0xB45309),
    (slate, 0x94A3B8),
    (0x9333EA, 0xA855F7),
    (0xC026D3, 0xE879F9),
    (0xA78BFA, 0xC4B5FD),
    (0x0284C7, 0x38BDF8),
    (0x1E3A8A, 0x3B82F6),
    (0x0F766E, 0x2DD4BF),
    (0x15803D, 0x22C55E),
    (0xD97706, 0xFBBF24),
    (0xC2410C, 0xFB923C),
    (0x701A75, 0xA21CAF),
    (0x334155, 0x475569),
  ];

  /// How far a color of one's own is lightened for the end of its gradient.
  static const double customLift = 0.18;
}
