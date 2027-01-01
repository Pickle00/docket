import 'package:docket/models/lyrics_model/lyrics_model.dart';
import 'package:flutter/material.dart';

/// Lyrics without timing: ordinary text to scroll through.
class PlainLyrics extends StatelessWidget {
  const PlainLyrics({
    required this.lines,
    required this.style,
    required this.gap,
    super.key,
  });

  final List<LyricLineModel> lines;
  final TextStyle style;
  final double gap;

  static const List<double> _fade = [0, 0.04, 0.8, 1];

  @override
  Widget build(BuildContext context) => ShaderMask(
    blendMode: BlendMode.dstIn,
    shaderCallback: (bounds) => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: _fade,
      colors: [
        style.color!.withAlpha(0),
        style.color!,
        style.color!,
        style.color!.withAlpha(0),
      ],
    ).createShader(bounds),
    child: ListView.separated(
      padding: EdgeInsets.symmetric(vertical: gap),
      itemCount: lines.length,
      separatorBuilder: (_, _) => SizedBox(height: gap),
      itemBuilder: (_, i) => Text(lines[i].text, style: style),
    ),
  );
}
