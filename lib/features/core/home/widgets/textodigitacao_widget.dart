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

class _DbluesTypewriterState extends State<DbluesTextodigitacao>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  late final AnimationController _cursor_controller;
  int _wordIndex = 0;
  int _charCount = 0;
  bool _deleting = false;

  TextStyle get _text_style => Get.textTheme.headlineLarge!.copyWith(
        color: AppColors.brand30,
        fontWeight: FontWeight.w600,
        fontStyle: FontStyle.italic,
      );

  bool get _pausado_no_fim {
    if (widget.words.isEmpty) return false;
    final word = widget.words[_wordIndex];
    return !_deleting && _charCount == word.length;
  }

  @override
  void initState() {
    super.initState();
    _cursor_controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 530),
    )..value = 1;
    _scheduleNext();
  }

  void _atualizarCursor() {
    if (_pausado_no_fim) {
      if (!_cursor_controller.isAnimating) {
        _cursor_controller.repeat(reverse: true);
      }
      return;
    }

    _cursor_controller
      ..stop()
      ..value = 1;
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
      _atualizarCursor();
      _scheduleNext();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cursor_controller.dispose();
    super.dispose();
  }

  ({double altura, double baseline}) _medirCursor(BuildContext context) {
    final painter = TextPainter(
      text: TextSpan(text: 'a', style: _text_style),
      textDirection: Directionality.of(context),
    )..layout();

    final boxes = painter.getBoxesForSelection(
      const TextSelection.collapsed(offset: 0),
    );
    if (boxes.isEmpty) {
      final fallback = _text_style.fontSize ?? 24;
      return (altura: fallback, baseline: fallback);
    }

    final box = boxes.first;
    final altura = box.bottom - box.top;
    return (altura: altura, baseline: altura);
  }

  @override
  Widget build(BuildContext context) {
    final word = widget.words.isEmpty ? '' : widget.words[_wordIndex];
    final text = word.substring(0, _charCount.clamp(0, word.length));
    final cursor = _medirCursor(context);

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: text, style: _text_style),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: Padding(
              padding: const EdgeInsets.only(left: AppSpacing.s01),
              child: Baseline(
                baseline: cursor.baseline,
                baselineType: TextBaseline.alphabetic,
                child: FadeTransition(
                  opacity: _cursor_controller.drive(
                    Tween<double>(begin: 0, end: 1),
                  ),
                  child: Container(
                    width: 2,
                    height: cursor.altura,
                    color: AppColors.textOnColor,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
