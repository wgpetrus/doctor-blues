import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../app_theme.dart';

/// Seletor de horário no padrão visual do app (colunas hora/minuto).
class DbluesTimeselector extends StatefulWidget {
  const DbluesTimeselector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String value;
  final ValueChanged<String> onChanged;

  @override
  State<DbluesTimeselector> createState() => _DbluesTimeselectorState();
}

class _DbluesTimeselectorState extends State<DbluesTimeselector> {
  static const _item_h = 40.0;
  static const _painel_h = 160.0;

  var _aberto = false;
  var _hora = 8;
  var _minuto = 0;
  var _hora_escolhida = false;

  final _hora_scroll = ScrollController();
  final _minuto_scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _aplicarValor(widget.value);
  }

  @override
  void didUpdateWidget(DbluesTimeselector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _aplicarValor(widget.value);
    }
  }

  @override
  void dispose() {
    _hora_scroll.dispose();
    _minuto_scroll.dispose();
    super.dispose();
  }

  void _aplicarValor(String valor) {
    final partes = valor.split(':');
    if (partes.length != 2) return;

    final hora = int.tryParse(partes[0]);
    final minuto = int.tryParse(partes[1]);
    if (hora == null || minuto == null) return;

    _hora = hora.clamp(0, 23);
    _minuto = minuto.clamp(0, 59);
  }

  String get _valorFormatado {
    final hora = _hora.toString().padLeft(2, '0');
    final minuto = _minuto.toString().padLeft(2, '0');
    return '$hora:$minuto';
  }

  void _notificarMudanca() {
    widget.onChanged(_valorFormatado);
  }

  void _alternarPainel() {
    setState(() {
      _aberto = !_aberto;
      if (_aberto) _hora_escolhida = false;
    });
    if (_aberto) _scrollParaSelecionado();
  }

  void _fecharPainel() {
    setState(() {
      _aberto = false;
      _hora_escolhida = false;
    });
  }

  void _scrollParaSelecionado() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_hora_scroll.hasClients) {
        _hora_scroll.jumpTo(_hora * _item_h);
      }
      if (_minuto_scroll.hasClients) {
        _minuto_scroll.jumpTo(_minuto * _item_h);
      }
    });
  }

  void _selecionarHora(int hora) {
    setState(() {
      _hora = hora;
      _hora_escolhida = true;
    });
    _notificarMudanca();
  }

  void _selecionarMinuto(int minuto) {
    setState(() => _minuto = minuto);
    _notificarMudanca();
    if (_hora_escolhida) _fecharPainel();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s04),
          decoration: BoxDecoration(
            color: AppColors.layer01,
            border: Border.all(
              color: _aberto ? AppColors.focus : AppColors.borderStrong,
              width: _aberto ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _valorFormatado,
                  style: Get.textTheme.bodyMedium?.copyWith(
                    fontSize: 15,
                    fontFamily: AppFonts.mono,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              GestureDetector(
                onTap: _alternarPainel,
                behavior: HitTestBehavior.opaque,
                child: const SizedBox(
                  width: 32,
                  height: 32,
                  child: Icon(
                    CarbonIcons.time,
                    size: 18,
                    color: AppColors.iconSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_aberto) ...[
          const SizedBox(height: AppSpacing.s03),
          _buildPainel(),
        ],
      ],
    );
  }

  Widget _buildPainel() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.layer01,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      padding: const EdgeInsets.all(AppSpacing.s03),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _buildColuna(
              titulo: 'Hora',
              total: 24,
              selecionado: _hora,
              scroll: _hora_scroll,
              onSelecionar: _selecionarHora,
            ),
          ),
          const SizedBox(width: AppSpacing.s03),
          Expanded(
            child: _buildColuna(
              titulo: 'Minuto',
              total: 60,
              selecionado: _minuto,
              scroll: _minuto_scroll,
              onSelecionar: _selecionarMinuto,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColuna({
    required String titulo,
    required int total,
    required int selecionado,
    required ScrollController scroll,
    required ValueChanged<int> onSelecionar,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          titulo.toUpperCase(),
          textAlign: TextAlign.center,
          style: Get.textTheme.labelSmall?.copyWith(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.s02),
        Container(
          height: _painel_h,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: ListView.builder(
            controller: scroll,
            itemExtent: _item_h,
            itemCount: total,
            itemBuilder: (context, index) {
              final ativo = index == selecionado;
              return GestureDetector(
                onTap: () => onSelecionar(index),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: ativo ? AppColors.brand60 : AppColors.layer01,
                    border: Border(
                      bottom: BorderSide(
                        color: ativo
                            ? AppColors.brand60
                            : AppColors.borderSubtle,
                      ),
                    ),
                  ),
                  child: Text(
                    index.toString().padLeft(2, '0'),
                    style: Get.textTheme.titleMedium?.copyWith(
                      fontFamily: AppFonts.mono,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: ativo
                          ? AppColors.textOnColor
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
