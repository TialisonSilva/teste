// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ItemCarrinhoStruct extends BaseStruct {
  ItemCarrinhoStruct({
    String? nome,
    String? imagem,
    double? valorSubtotal,
    int? quantidadePrato,
    String? observacao,
  })  : _nome = nome,
        _imagem = imagem,
        _valorSubtotal = valorSubtotal,
        _quantidadePrato = quantidadePrato,
        _observacao = observacao;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "imagem" field.
  String? _imagem;
  String get imagem => _imagem ?? '';
  set imagem(String? val) => _imagem = val;

  bool hasImagem() => _imagem != null;

  // "valorSubtotal" field.
  double? _valorSubtotal;
  double get valorSubtotal => _valorSubtotal ?? 0.0;
  set valorSubtotal(double? val) => _valorSubtotal = val;

  void incrementValorSubtotal(double amount) =>
      valorSubtotal = valorSubtotal + amount;

  bool hasValorSubtotal() => _valorSubtotal != null;

  // "quantidadePrato" field.
  int? _quantidadePrato;
  int get quantidadePrato => _quantidadePrato ?? 0;
  set quantidadePrato(int? val) => _quantidadePrato = val;

  void incrementQuantidadePrato(int amount) =>
      quantidadePrato = quantidadePrato + amount;

  bool hasQuantidadePrato() => _quantidadePrato != null;

  // "observacao" field.
  String? _observacao;
  String get observacao => _observacao ?? '';
  set observacao(String? val) => _observacao = val;

  bool hasObservacao() => _observacao != null;

  static ItemCarrinhoStruct fromMap(Map<String, dynamic> data) =>
      ItemCarrinhoStruct(
        nome: data['nome'] as String?,
        imagem: data['imagem'] as String?,
        valorSubtotal: castToType<double>(data['valorSubtotal']),
        quantidadePrato: castToType<int>(data['quantidadePrato']),
        observacao: data['observacao'] as String?,
      );

  static ItemCarrinhoStruct? maybeFromMap(dynamic data) => data is Map
      ? ItemCarrinhoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'nome': _nome,
        'imagem': _imagem,
        'valorSubtotal': _valorSubtotal,
        'quantidadePrato': _quantidadePrato,
        'observacao': _observacao,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'imagem': serializeParam(
          _imagem,
          ParamType.String,
        ),
        'valorSubtotal': serializeParam(
          _valorSubtotal,
          ParamType.double,
        ),
        'quantidadePrato': serializeParam(
          _quantidadePrato,
          ParamType.int,
        ),
        'observacao': serializeParam(
          _observacao,
          ParamType.String,
        ),
      }.withoutNulls;

  static ItemCarrinhoStruct fromSerializableMap(Map<String, dynamic> data) =>
      ItemCarrinhoStruct(
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
        imagem: deserializeParam(
          data['imagem'],
          ParamType.String,
          false,
        ),
        valorSubtotal: deserializeParam(
          data['valorSubtotal'],
          ParamType.double,
          false,
        ),
        quantidadePrato: deserializeParam(
          data['quantidadePrato'],
          ParamType.int,
          false,
        ),
        observacao: deserializeParam(
          data['observacao'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ItemCarrinhoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ItemCarrinhoStruct &&
        nome == other.nome &&
        imagem == other.imagem &&
        valorSubtotal == other.valorSubtotal &&
        quantidadePrato == other.quantidadePrato &&
        observacao == other.observacao;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([nome, imagem, valorSubtotal, quantidadePrato, observacao]);
}

ItemCarrinhoStruct createItemCarrinhoStruct({
  String? nome,
  String? imagem,
  double? valorSubtotal,
  int? quantidadePrato,
  String? observacao,
}) =>
    ItemCarrinhoStruct(
      nome: nome,
      imagem: imagem,
      valorSubtotal: valorSubtotal,
      quantidadePrato: quantidadePrato,
      observacao: observacao,
    );
