import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/rpp/main_r_p_p/control_botton/control_botton_widget.dart';
import '/rpp/widget/see_pic/see_pic_widget.dart';
import '/utils/navbar_r_p_p_widget/navbar_r_p_p_widget_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'home_r_p_p_widget.dart' show HomeRPPWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeRPPModel extends FlutterFlowModel<HomeRPPWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Control_botton component.
  late ControlBottonModel controlBottonModel;
  // Model for navbar_RPP_widget component.
  late NavbarRPPWidgetModel navbarRPPWidgetModel;

  @override
  void initState(BuildContext context) {
    controlBottonModel = createModel(context, () => ControlBottonModel());
    navbarRPPWidgetModel = createModel(context, () => NavbarRPPWidgetModel());
  }

  @override
  void dispose() {
    controlBottonModel.dispose();
    navbarRPPWidgetModel.dispose();
  }
}
