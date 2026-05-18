import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'confirmacao_email_widget.dart' show ConfirmacaoEmailWidget;
import 'package:flutter/material.dart';

class ConfirmacaoEmailModel extends FlutterFlowModel<ConfirmacaoEmailWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Stores action output result for [Backend Call - API (validarOTP)] action in Button widget.
  ApiCallResponse? apiResults2a;
  // Stores action output result for [Backend Call - API (enviarOTP)] action in Text widget.
  ApiCallResponse? apiResultefn;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}
