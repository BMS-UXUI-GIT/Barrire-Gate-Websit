import '/chat_normal/calling/calling_widget.dart';
import '/chat_normal/richmenu/richmenu_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/index.dart';
import 'chat_bot_widget.dart' show ChatBotWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChatBotModel extends FlutterFlowModel<ChatBotWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for richmenu component.
  late RichmenuModel richmenuModel1;
  // Model for richmenu component.
  late RichmenuModel richmenuModel2;
  // Model for richmenu component.
  late RichmenuModel richmenuModel3;
  // Model for richmenu component.
  late RichmenuModel richmenuModel4;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {
    richmenuModel1 = createModel(context, () => RichmenuModel());
    richmenuModel2 = createModel(context, () => RichmenuModel());
    richmenuModel3 = createModel(context, () => RichmenuModel());
    richmenuModel4 = createModel(context, () => RichmenuModel());
  }

  @override
  void dispose() {
    richmenuModel1.dispose();
    richmenuModel2.dispose();
    richmenuModel3.dispose();
    richmenuModel4.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
