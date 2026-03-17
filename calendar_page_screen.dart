import 'package:flutter/material.dart';

class CalendarPageScreen extends StatefulWidget {
  const CalendarPageScreen({super.key});

  @override
  State<CalendarPageScreen> createState() => _CalendarPageScreenState();
}

class _CalendarPageScreenState extends State<CalendarPageScreen> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Calendar Page",
        style: TextStyle(fontSize: 22),
      ),
    );
  }
}
