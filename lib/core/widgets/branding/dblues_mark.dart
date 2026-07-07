import 'package:flutter/material.dart';

/// Logomarca do DoctorBlues (`lib/assets/images/logo.webp`).
class DbluesMark extends StatelessWidget {
  const DbluesMark({super.key, this.size = 24});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'lib/assets/images/logo.webp',
      width: size,
      height: size,
    );
  }
}
