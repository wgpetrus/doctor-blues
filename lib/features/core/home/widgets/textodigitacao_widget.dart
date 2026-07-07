import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_theme.dart';

/// Efeito de digitação que alterna entre as especialidades sugeridas no hero
/// da Home. Estado é puramente visual — não representa regra de negócio.
class DbluesTextodigitacao extends StatefulWidget {
  const DbluesTextodigitacao({super.key, required this.words});

  final List<String> words;

  @override
  State<DbluesTextodigitacao> createState() => _DbluesTypewriterState();
}

class _DbluesTypewriterState extends State<DbluesTextodigitacao> {
  Timer? _timer;
  int _wordIndex = 0;
  int _charCount = 0;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    _scheduleNext();
  }

  void _scheduleNext() {
    if (widget.words.isEmpty) return;
    final word = widget.words[_wordIndex];
    final delay = _deleting
        ? const Duration(milliseconds: 35)
        : _charCount == word.length
        ? const Duration(milliseconds: 1700)
        : const Duration(milliseconds: 70);

    _timer = Timer(delay, () {
      if (!mounted) return;
      setState(() {
        if (_deleting) {
          if (_charCount > 0) {
            _charCount--;
          } else {
            _deleting = false;
            _wordIndex = (_wordIndex + 1) % widget.words.length;
          }
        } else {
          if (_charCount < word.length) {
            _charCount++;
          } else {
            _deleting = true;
          }
        }
      });
      _scheduleNext();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final word = widget.words.isEmpty ? '' : widget.words[_wordIndex];
    final text = word.substring(0, _charCount.clamp(0, word.length));

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: text,
            style: Get.textTheme.headlineLarge?.copyWith(
              color: AppColors.brand30,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic,
            ),
          ),
          const TextSpan(text: '\u200B'),
        ],
      ),
    );
  }
}
