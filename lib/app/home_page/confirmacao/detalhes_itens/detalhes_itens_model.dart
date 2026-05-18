import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'detalhes_itens_widget.dart' show DetalhesItensWidget;
import 'package:flutter/material.dart';

class DetalhesItensModel extends FlutterFlowModel<DetalhesItensWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for qtdPrato widget.
  int? qtdPratoValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
