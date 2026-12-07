import 'dart:async';
import 'package:flutter/material.dart';

class PlayerClock extends StatefulWidget {
  const PlayerClock({
    super.key,
    required this.remainingMs,
    required this.clockIsActive,
  });

  final int Function() remainingMs;
  final bool clockIsActive;

  @override
  State<PlayerClock> createState() => _PlayerClockState();
}

class _PlayerClockState extends State<PlayerClock> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (!mounted) return;
      if (widget.clockIsActive) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  String _formatTime(int totalMs) {
    if (totalMs <= 0) return '0:00';
    final totalSeconds = (totalMs + 999) ~/ 1000;
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _formatTime(widget.remainingMs()),
      style: TextStyle(
        fontFamily: 'monospace',
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: widget.clockIsActive
            ? const Color.fromARGB(200, 0, 8, 34)
            : const Color.fromARGB(190, 0, 8, 34),
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}