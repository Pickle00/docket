final Stopwatch _clock = Stopwatch()..start();

/// Time since the app started. Unlike the time of day it never jumps.
Duration appClock() => _clock.elapsed;
