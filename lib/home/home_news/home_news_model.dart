import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home/widget/first_popup/first_popup_widget.dart';
import '/home/widget/warning_s_o_s/warning_s_o_s_widget.dart';
import '/me/widget/change_account/change_account_widget.dart';
import '/rpp/widget/see_pic/see_pic_widget.dart';
import '/utils/navbar_widget/navbar_widget_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'home_news_widget.dart' show HomeNewsWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeNewsModel extends FlutterFlowModel<HomeNewsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navbar_widget component.
  late NavbarWidgetModel navbarWidgetModel;

  @override
  void initState(BuildContext context) {
    navbarWidgetModel = createModel(context, () => NavbarWidgetModel());
  }

  @override
  void dispose() {
    navbarWidgetModel.dispose();
  }
}
