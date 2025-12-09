import 'package:flutter/material.dart';
Widget socialButton(IconData icon, Color color) {
    return CircleAvatar(
      radius: 25,
      backgroundColor: color.withValues(alpha:0.1),
      child: IconButton(
        onPressed: () {},
        icon: Icon(icon, color: color),
      ),
    );
  }