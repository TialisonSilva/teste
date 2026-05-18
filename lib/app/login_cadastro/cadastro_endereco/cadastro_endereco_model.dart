import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cadastro_endereco_widget.dart' show CadastroEnderecoWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CadastroEnderecoModel extends FlutterFlowModel<CadastroEnderecoWidget> {
  ///  Local state fields for this component.

  bool preencherCep = true;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TxtCep widget.
  FocusNode? txtCepFocusNode;
  TextEditingController? txtCepTextController;
  late MaskTextInputFormatter txtCepMask;
  String? Function(BuildContext, String?)? txtCepTextControllerValidator;
  String? _txtCepTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo cep é obrigatorio';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (nomcep)] action in TxtCep widget.
  ApiCallResponse? apiResulti6o;
  // State field(s) for TxtLogradouro widget.
  FocusNode? txtLogradouroFocusNode;
  TextEditingController? txtLogradouroTextController;
  String? Function(BuildContext, String?)? txtLogradouroTextControllerValidator;
  String? _txtLogradouroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo logradouro é obrigatorio';
    }

    return null;
  }

  // State field(s) for TxtBairro widget.
  FocusNode? txtBairroFocusNode;
  TextEditingController? txtBairroTextController;
  String? Function(BuildContext, String?)? txtBairroTextControllerValidator;
  String? _txtBairroTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo bairro é obrigatorio';
    }

    return null;
  }

  // State field(s) for TxtNumero widget.
  FocusNode? txtNumeroFocusNode;
  TextEditingController? txtNumeroTextController;
  String? Function(BuildContext, String?)? txtNumeroTextControllerValidator;
  String? _txtNumeroTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo numero é obrigatorio';
    }

    return null;
  }

  // State field(s) for TxtComplemento widget.
  FocusNode? txtComplementoFocusNode;
  TextEditingController? txtComplementoTextController;
  String? Function(BuildContext, String?)?
      txtComplementoTextControllerValidator;
  String? _txtComplementoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo complemento é obrigatorio';
    }

    return null;
  }

  // State field(s) for TxtReferencia widget.
  FocusNode? txtReferenciaFocusNode;
  TextEditingController? txtReferenciaTextController;
  String? Function(BuildContext, String?)? txtReferenciaTextControllerValidator;
  String? _txtReferenciaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo referencia é obrigatorio';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    txtCepTextControllerValidator = _txtCepTextControllerValidator;
    txtLogradouroTextControllerValidator =
        _txtLogradouroTextControllerValidator;
    txtBairroTextControllerValidator = _txtBairroTextControllerValidator;
    txtNumeroTextControllerValidator = _txtNumeroTextControllerValidator;
    txtComplementoTextControllerValidator =
        _txtComplementoTextControllerValidator;
    txtReferenciaTextControllerValidator =
        _txtReferenciaTextControllerValidator;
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
