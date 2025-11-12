import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'welcome_back_widget.dart' show WelcomeBackWidget;
import 'package:flutter/material.dart';

class WelcomeBackModel extends FlutterFlowModel<WelcomeBackWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  // State field(s) for ConfirmPin widget.
  FocusNode? confirmPinFocusNode;
  TextEditingController? confirmPinTextController;
  late bool confirmPinVisibility;
  String? Function(BuildContext, String?)? confirmPinTextControllerValidator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  bool boolean = false;

  @override
  void initState(BuildContext context) {
    confirmPinVisibility = false;
  }

  @override
  void dispose() {
    emailFocusNode?.dispose();
    emailTextController?.dispose();

    confirmPinFocusNode?.dispose();
    confirmPinTextController?.dispose();
  }
}
