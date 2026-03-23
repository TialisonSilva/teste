import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _NomeCompleto = '';
  String get NomeCompleto => _NomeCompleto;
  set NomeCompleto(String value) {
    _NomeCompleto = value;
  }

  String _Email = '';
  String get Email => _Email;
  set Email(String value) {
    _Email = value;
  }

  String _Celular = '';
  String get Celular => _Celular;
  set Celular(String value) {
    _Celular = value;
  }

  String _Cep = '';
  String get Cep => _Cep;
  set Cep(String value) {
    _Cep = value;
  }

  String _Logradouro = '';
  String get Logradouro => _Logradouro;
  set Logradouro(String value) {
    _Logradouro = value;
  }

  String _Bairro = '';
  String get Bairro => _Bairro;
  set Bairro(String value) {
    _Bairro = value;
  }

  String _Numero = '';
  String get Numero => _Numero;
  set Numero(String value) {
    _Numero = value;
  }

  String _Complemento = '';
  String get Complemento => _Complemento;
  set Complemento(String value) {
    _Complemento = value;
  }

  String _Referencia = '';
  String get Referencia => _Referencia;
  set Referencia(String value) {
    _Referencia = value;
  }
}
