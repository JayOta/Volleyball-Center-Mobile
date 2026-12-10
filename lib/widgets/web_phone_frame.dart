import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Desenha o app dentro de uma "moldura de celular", com fundo branco em volta.
///
/// Usado SOMENTE na web (ver o `builder` do MaterialApp em main.dart).
/// Se a janela for estreita (ex.: alguém abrindo o site pelo celular),
/// a moldura não é desenhada e o app ocupa a tela inteira.
///
/// Como funciona: o app é SEMPRE desenhado com a largura de um celular real
/// (390px lógicos), e o celular inteiro é reduzido visualmente com um
/// FittedBox ("zoom out") para caber na janela. Assim o layout fica igual ao
/// de um celular de verdade, mesmo em telas de notebook baixas.
class WebPhoneFrame extends StatelessWidget {
  final Widget child;

  const WebPhoneFrame({super.key, required this.child});

  // Tamanho lógico da "tela" do celular (como um iPhone de 390 x 844)
  static const double _larguraTela = 390;
  static const double _alturaTelaPadrao = 844;
  // Altura mínima da tela (como um iPhone SE), para telas de janela baixa
  static const double _alturaTelaMinima = 667;

  // Abaixo dessa escala o texto fica pequeno demais; preferimos então
  // deixar o celular um pouco mais "baixinho" em vez de encolher mais.
  static const double _escalaMinimaConfortavel = 0.8;

  // Abaixo dessa largura de janela, consideramos que já é um celular de verdade
  static const double _larguraMinimaParaMoldura = 600;

  static const double _bezel = 12; // espessura da borda preta
  static const double _raioExterno = 48;
  static const double _raioTela = _raioExterno - _bezel;
  static const double _margem = 24; // espaço entre o celular e a janela

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final janela = mediaQuery.size;

    // Janela estreita: mostra o app em tela cheia, sem moldura
    if (janela.width < _larguraMinimaParaMoldura) {
      return child;
    }

    // --- Cálculo do tamanho e da escala ---
    final disponivel = janela.height - _margem * 2;

    var alturaTela = _alturaTelaPadrao;
    var escala = math.min(1.0, disponivel / (alturaTela + _bezel * 2));

    if (escala < _escalaMinimaConfortavel) {
      // Em vez de encolher demais, deixa o celular mais baixo
      alturaTela = math.max(
        _alturaTelaMinima,
        disponivel / _escalaMinimaConfortavel - _bezel * 2,
      );
      alturaTela = math.min(alturaTela, _alturaTelaPadrao);
      escala = disponivel / (alturaTela + _bezel * 2);
    }

    final larguraCelular = _larguraTela + _bezel * 2;
    final alturaCelular = alturaTela + _bezel * 2;

    // Celular no tamanho "real" (lógico), antes da redução
    final celular = SizedBox(
      width: larguraCelular,
      height: alturaCelular,
      child: Container(
        padding: const EdgeInsets.all(_bezel),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(_raioExterno),
        ),
        child: Stack(
          // Permite desenhar a "câmera" por cima da borda preta
          clipBehavior: Clip.none,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(_raioTela),
              // O app enxerga uma tela de 390 x alturaTela, como um celular
              child: MediaQuery(
                data: mediaQuery.copyWith(
                  size: Size(_larguraTela, alturaTela),
                  padding: EdgeInsets.zero,
                  viewPadding: EdgeInsets.zero,
                ),
                child: child,
              ),
            ),
            // "Câmera" no meio da borda superior
            Positioned(
              top: -_bezel + 3,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 60,
                  height: 6,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2A2A),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return ColoredBox(
      color: Colors.white,
      child: Center(
        // A sombra fica fora do FittedBox para não ser "achatada"
        child: Container(
          width: larguraCelular * escala,
          height: alturaCelular * escala,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_raioExterno * escala),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 30,
                offset: Offset(0, 12),
              ),
            ],
          ),
          // FittedBox reduz o celular inteiro (e ajusta os cliques também)
          child: FittedBox(
            fit: BoxFit.contain,
            child: celular,
          ),
        ),
      ),
    );
  }
}
