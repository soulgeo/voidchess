import 'dart:async';
import 'package:flutter/material.dart';

class Clock extends StatefulWidget{
  const Clock ({
    super.key,
    required this.timeControl, // starting time in minutes
  });
  final int timeControl;

  @override
  State<Clock> createState() => _ClockState();
}

class _ClockState extends State<Clock> {
  Timer? _timer;
  late int _timerDuration;

  @override
  void initState() {
    super.initState();
    _timerDuration = widget.timeControl * 60;
    startTimer();
  } 

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (!mounted) return;
      
      if(_timerDuration == 0) {
        timer.cancel();
        _timer = null;
        setState(() {
          _timerDuration = 0;
        });
      } else {
        setState(() {
          _timerDuration--;
        });
      }
    });
  }

  String _formatTime(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _formatTime(_timerDuration),
      style: const TextStyle(
        fontFamily: 'monospace',
        fontSize: 24, 
        fontWeight: FontWeight.bold,
        color: Color.fromARGB(212, 0, 8, 34),
        fontFeatures: [FontFeature.tabularFigures()],
      ),
    );
  }
}


