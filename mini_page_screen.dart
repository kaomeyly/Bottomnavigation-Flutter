import 'package:flutter/material.dart';

class MiniPageScreen extends StatefulWidget {
  const MiniPageScreen({super.key});

  @override
  State<MiniPageScreen> createState() => _MiniPageScreenState();
}

class _MiniPageScreenState extends State<MiniPageScreen> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Mini Page",
        style: TextStyle(fontSize: 22),
      ),
    );
  }
}
