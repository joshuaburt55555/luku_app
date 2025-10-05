import 'package:flutter/material.dart';

import '../tokens.dart';

class Tokens with ChangeNotifier {
  final List<Token> _tokens = [
    Token(
      value: '22137288267097736320',
      units: 14.0,
    ),
    Token(
      value: '74478542933326200574',
      units: 28.0,
    ),
    Token(
      value: '93158328564082679046',
      units: 56.0,
    ),
    Token(
      value: '25336567040601387911',
      units: 112.0,
    ),
    Token(
      value: '75338536558646845193',
      units: 224.0,
    ),
    Token(
      value: '10503484799360584970',
      units: 448.0,
    ),
    Token(
      value: '35155747445423992878',
      units: 896.0,
    ),
  ];

  List<Token> get tokens {
    return [..._tokens];
  }
}
