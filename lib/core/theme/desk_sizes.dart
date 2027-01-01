/// Measures of the desk display from the Figma file, where the screen is
/// [width] by [height] units. Larger screens scale all of it.
abstract final class DeskSizes {
  static const double width = 915;
  static const double height = 412;
  static const double maxTextScale = 1.3;

  // Pages.
  static const double margin = 40;
  static const double marginTop = 20;
  static const double marginBottom = 28;
  static const double marginBesideDots = 47;
  static const double tileGap = 15;
  static const double cardGap = 20;
  static const double tilePadding = 26;
  static const double tileRadius = 44;
  static const double dotsBottom = 11;
  static const double dotsRight = 17;
  static const double tileDotsRight = 18;

  // Dots.
  static const double dot = 6;
  static const double dotCurrent = 18;
  static const double dotGap = 7;
  static const double dotOpacity = 0.55;

  // Rings and graphs.
  static const double ringMedium = 168;
  static const double ringMediumStroke = 18;
  static const double ringLarge = 304;
  static const double ringLargeStroke = 28;
  static const double ringColumn = 180;
  static const double nestedRings = 332;
  static const double nestedStroke = 30;
  static const double nestedStep = 36;
  static const double tintOpacity = 0.2;
  static const double areaOpacity = 0.24;
  static const double lineStroke = 3.5;
  static const double sparkStroke = 2.5;
  static const double sparkWidth = 104;
  static const double sparkHeight = 40;
  static const double graphHeight = 120;
  static const double networkGraphHeight = 130;
  static const double badge = 44;
  static const double readingWidth = 84;
  static const double splitGap = 2;
  static const double splitBar = 20;
  static const double driveBar = 14;
  static const double keyDot = 11;

  // Graph tiles on Home.
  static const double graphCardPadding = 16;
  static const double graphCardPaddingDots = 36;
  static const double graphTileGap = 12;
  static const double graphTileRadius = 28;
  static const double graphTilePadding = 16;
  static const double graphTilePaddingTop = 14;
  static const double graphTileHistory = 46;
  static const double graphTileTint = 0.14;
  static const double areaFadeOpacity = 0.5;

  // Song.
  static const double coverSmall = 60;
  static const double coverSmallRadius = 14;
  static const double coverTile = 68;
  static const double coverTileRadius = 16;
  static const double coverTileLarge = 176;
  static const double coverTileLargeRadius = 26;
  static const double coverPage = 300;
  static const double coverPageLarge = 332;
  static const double coverPageRadius = 30;
  static const double playerRight = 64;
  static const double lyricsRight = 75;
  static const double progress = 8;
  static const double button = 56;
  static const double buttonLarge = 76;
  static const double buttonIcon = 28;
  static const double skipIcon = 34;
  static const double buttonLargeIcon = 38;
  static const double coverOpacity = 0.35;
  static const double shadeOpacity = 0.34;

  // PC pages.
  static const double ringsTop = 30;
  static const double listTop = 37;
  static const double listWidth = 456;
  static const double detailsWidth = 476;
  static const double detailsGap = 48;
  static const double columnGap = 40;
  static const double rowGap = 6;
  static const double badgeGap = 14;
  static const double sectionGap = 18;

  // Music pages.
  static const double playerGap = 44;
  static const double playerWidth = 467;
  static const double controlGap = 22;
  static const double controlGapCompact = 6;
  static const double blur = 60;
  static const double backdropOverflow = 1.2;

  // Volume.
  static const double volumeButton = 40;
  static const double volumeButtonIcon = 20;
  static const double volumeButtonRight = 2;
  static const double volumeButtonBottom = 0;
  static const double volumeIcon = 22;
  static const double volumeBar = 48;
  static const double volumeBarGap = 12;
  static const double volumeBarPadding = 20;
  static const double drawerWidth = 600;
  static const double drawerRadius = 30;
  static const double drawerTop = 10;
  static const double drawerClose = 44;
  static const double drawerSectionGap = 12;
  static const double drawerLabelGap = 6;
  static const double drawerScrollbar = 4;
  static const double drawerScrollbarRight = 7;
  static const double scrimOpacity = 0.66;

  // Volume mixer apps.
  static const double volumeAppIcon = 28;
  static const double volumeAppIconMuted = 24;
  static const double mutedIconOpacity = 0.35;
  static const double volumeSlash = 48;

  // Top apps.
  static const double appCardWidth = 330;
  static const double appColumnGap = 22;
  static const double appHeaderHeight = 64;
  static const double appHeaderGap = 8;
  static const double appHeroIcon = 104;
  static const double appHeroPadding = 30;
  static const double appHeroPaddingTop = 32;
  static const double appHeroGlow = 220;
  static const double appHeroGlowOut = 30;
  static const double appHeroGlowOpacity = 0.45;
  static const double appHeroTint = 0.28;
  static const double appHeroTintEnd = 0.75;
  static const double appRowHeight = 64;
  static const double appRowGap = 10;
  static const double appRowRadius = 22;
  static const double appRowIcon = 40;
  static const double appRowInset = 14;
  static const double appRowEnd = 22;
  static const double appShareStart = 0.08;
  static const double appShareEnd = 0.38;
  static const double appSwitchWidth = 168;
  static const double appSwitchHeight = 40;
  static const double appSwitchInset = 3;

  // Microphone.
  static const double micEdge = 4;
  static const double micHalo = 188;
  static const double micDisc = 140;
  static const double micToastIcon = 72;
  static const double micToastGap = 26;
  static const double micToastOpacity = 0.92;
  static const double micHaloOpacity = 0.22;
  static const double micHintOpacity = 0.7;

  // Clock.
  static const double clockTop = 34;

  // Stream.
  static const double streamInset = 28;
  static const double streamPillInset = 24;
  static const double streamGap = 11;
  static const double streamGlowReach = 0.9;
  static const double streamGlowOpacity = 0.4;
  static const double streamButton = 72;
  static const double streamButtonRadius = 20;
  static const double streamButtonIcon = 22;
  static const double streamButtonGap = 6;
  static const double streamButtonGapAbove = 3;
  static const double streamMessageIcon = 56;
  static const double disabledOpacity = 0.45;
  static const double pillHeight = 34;
  static const double pillPadding = 13;
  static const double pillGap = 7;
  static const double pillDot = 8;
  static const double pillTint = 0.08;
  static const double recordingMark = 2;
  static const double recordingHeight = 28;
  static const double recordingBottom = 4;
  static const double mixerIcon = 18;
  static const double mixerTop = 7;
  static const double scenesTop = 5;
  static const double sceneHeight = 88;
  static const double sceneGap = 12;
  static const double sceneRadius = 24;
  static const double sceneRadiusLarge = 28;
  static const double sceneInset = 12;
  static const double sceneBadge = 34;
  static const double sceneBadgeRadius = 12;
  static const double sceneBadgeLarge = 40;
  static const double sceneBadgeRadiusLarge = 14;
  static const double sceneCheck = 24;
  static const double sceneCheckIcon = 16;
  static const double sceneNameLeft = 14;
  static const double sceneNameBottom = 8;
  static const double sceneNameOpacity = 0.92;
  static const double sceneMark = 84;
  static const double sceneMarkLarge = 72;
  static const double sceneMarkOut = 14;
  static const double sceneMarkOpacity = 0.14;
  static const double sceneMarkOpacityActive = 0.24;
  static const double sceneTintStart = 0.22;
  static const double sceneTintEnd = 0.05;
  static const double sceneGlow = 20;
  static const double sceneGlowDrop = 6;
  static const double sceneGlowOpacity = 0.6;
  static const double sourceRadius = 22;
  static const double sourceBadge = 32;
  static const double sourceIcon = 18;
  static const double sourceGap = 4;
  static const double sourceOffEdge = 1.5;
  static const double sourceOffEdgeOpacity = 0.55;
  static const double allScenesHeaderTop = 16;
  static const double allScenesHeader = 54;
  static const double allScenesHeaderGap = 6;
  static const double allScenesBottom = 36;
  static const double allScenesTimeGap = 14;
  static const double allScenesReadingGap = 24;
  static const double allScenesMixerGap = 28;
  static const double stackDotsRight = 14;
  static const double onAirTop = 7;
  static const double onAirWidth = 200;
  static const double onAirHeight = 6;
  static const double liveTabRadius = 10;

  /// How far the display moves to protect an OLED screen.
  static const double shift = 3;

  static const double iconSmall = 20;
  static const double icon = 24;
  static const double iconMedium = 28;
  static const double iconLarge = 36;

  /// How much of the display stays visible without a connection.
  static const double staleOpacity = 0.35;
}
