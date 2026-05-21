import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const DigitalClockApp());
}

class DigitalClockApp extends StatelessWidget {
  const DigitalClockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital Clock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00E5FF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const ClockScreen(),
    );
  }
}

class ClockScreen extends StatefulWidget {
  const ClockScreen({super.key});

  @override
  State<ClockScreen> createState() => _ClockScreenState();
}

class _ClockScreenState extends State<ClockScreen> {
  late String _time;
  late String _date;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateDateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateDateTime());
  }

  void _updateDateTime() {
    final now = DateTime.now();
    setState(() {
      final hour = now.hour % 12;
      final h = hour == 0 ? 12 : hour;
      final ampm = now.hour < 12 ? 'AM' : 'PM';
      _time = '${_pad(h)}:${_pad(now.minute)}:${_pad(now.second)} $ampm';
      _date = '${_weekday(now.weekday)}, ${_month(now.month)} ${now.day}, ${now.year}';
    });
  }

  String _pad(int n) => n.toString().padLeft(2, '0');

  String _weekday(int w) {
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return days[w - 1];
  }

  String _month(int m) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[m - 1];
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF0D1B2A)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'DIGITAL CLOCK',
              style: TextStyle(
                fontSize: 14,
                letterSpacing: 6,
                color: Color(0xFF00E5FF),
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 40),
            Text(
              _time,
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.w200,
                color: Colors.white,
                letterSpacing: 8,
                fontFamily: 'monospace',
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _date,
              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF8899AA),
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
