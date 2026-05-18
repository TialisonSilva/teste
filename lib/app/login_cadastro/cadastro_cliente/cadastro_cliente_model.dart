import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'cadastro_cliente_widget.dart' show CadastroClienteWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CadastroClienteModel extends FlutterFlowModel<CadastroClienteWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  String? _nameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo nome completo é obrigatorio';
    }

    if (val.length < 6) {
      return 'Requires at least 6 characters.';
    }

    return null;
  }

  // State field(s) for cpf widget.
  FocusNode? cpfFocusNode;
  TextEditingController? cpfTextController;
  late MaskTextInputFormatter cpfMask;
  String? Function(BuildContext, String?)? cpfTextControllerValidator;
  String? _cpfTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo CPF é obrigatorio';
    }

    if (val.length < 11) {
      return 'Requires at least 11 characters.';
    }
    if (val.length > 14) {
      return 'Maximum 14 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo e-mail é obrigatorio';
    }

    if (val.length < 5) {
      return 'Requires at least 5 characters.';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'E-mail invalido';
    }
    return null;
  }

  // State field(s) for Celular widget.
  FocusNode? celularFocusNode;
  TextEditingController? celularTextController;
  late MaskTextInputFormatter celularMask;
  String? Function(BuildContext, String?)? celularTextControllerValidator;
  String? _celularTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo telefone é obrigatorio';
    }

    if (val.length < 11) {
      return 'Requires at least 11 characters.';
    }

    return null;
  }

  // State field(s) for password widget.
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  String? _passwordTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'campo senha é obrigatorio';
    }

    if (val.length < 6) {
      return 'Minimo de 6 caracteres';
    }

    return null;
  }

  // State field(s) for ConfirmaodeSenha widget.
  FocusNode? confirmaodeSenhaFocusNode;
  TextEditingController? confirmaodeSenhaTextController;
  late bool confirmaodeSenhaVisibility;
  String? Function(BuildContext, String?)?
      confirmaodeSenhaTextControllerValidator;
  String? _confirmaodeSenhaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Confirmação de senha é obrigatorio';
    }

    if (val.length < 6) {
      return 'Minimo de 6 caracteres';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (authCadastro)] action in Proximo widget.
  ApiCallResponse? postCadastro;

  @override
  void initState(BuildContext context) {
    nameTextControllerValidator = _nameTextControllerValidator;
    cpfTextControllerValidator = _cpfTextControllerValidator;
    emailTextControllerValidator = _emailTextControllerValidator;
    celularTextControllerValidator = _celularTextControllerValidator;
    passwordVisibility = false;
    passwordTextControllerValidator = _passwordTextControllerValidator;
    confirmaodeSenhaVisibility = false;
    confirmaodeSenhaTextControllerValidator =
        _confirmaodeSenhaTextControllerValidator;
  }

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    cpfFocusNode?.dispose();
    cpfTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    celularFocusNode?.dispose();
    celularTextController?.dispose();

    passwordFocusNode?.dispose();
    passwordTextController?.dispose();

    confirmaodeSenhaFocusNode?.dispose();
    confirmaodeSenhaTextController?.dispose();
  }
}
