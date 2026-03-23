import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cadastro_endereco_widget.dart' show CadastroEnderecoWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CadastroEnderecoModel extends FlutterFlowModel<CadastroEnderecoWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TxtCep widget.
  FocusNode? txtCepFocusNode;
  TextEditingController? txtCepTextController;
  late MaskTextInputFormatter txtCepMask;
  String? Function(BuildContext, String?)? txtCepTextControllerValidator;
  String? _txtCepTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ex: João Paulo da Silva is required';
    }

    if (val.length < 8) {
      return 'Minimo 8 caracteres';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (nomcep)] action in TxtCep widget.
  ApiCallResponse? apiResulti6o;
  // State field(s) for TxtLogradouro widget.
  FocusNode? txtLogradouroFocusNode;
  TextEditingController? txtLogradouroTextController;
  String? Function(BuildContext, String?)? txtLogradouroTextControllerValidator;
  // State field(s) for TxtBairro widget.
  FocusNode? txtBairroFocusNode;
  TextEditingController? txtBairroTextController;
  String? Function(BuildContext, String?)? txtBairroTextControllerValidator;
  // State field(s) for TxtNumero widget.
  FocusNode? txtNumeroFocusNode;
  TextEditingController? txtNumeroTextController;
  String? Function(BuildContext, String?)? txtNumeroTextControllerValidator;
  // State field(s) for TxtComplemento widget.
  FocusNode? txtComplementoFocusNode;
  TextEditingController? txtComplementoTextController;
  String? Function(BuildContext, String?)?
      txtComplementoTextControllerValidator;
  // State field(s) for TxtReferencia widget.
  FocusNode? txtReferenciaFocusNode;
  TextEditingController? txtReferenciaTextController;
  String? Function(BuildContext, String?)? txtReferenciaTextControllerValidator;

  @override
  void initState(BuildContext context) {
    txtCepTextControllerValidator = _txtCepTextControllerValidator;
  }

  @override
  void dispose() {
    txtCepFocusNode?.dispose();
    txtCepTextController?.dispose();

    txtLogradouroFocusNode?.dispose();
    txtLogradouroTextController?.dispose();

    txtBairroFocusNode?.dispose();
    txtBairroTextController?.dispose();

    txtNumeroFocusNode?.dispose();
    txtNumeroTextController?.dispose();

    txtComplementoFocusNode?.dispose();
    txtComplementoTextController?.dispose();

    txtReferenciaFocusNode?.dispose();
    txtReferenciaTextController?.dispose();
  }
}
