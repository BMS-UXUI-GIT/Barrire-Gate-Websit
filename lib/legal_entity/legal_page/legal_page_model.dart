import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home/widget/first_popup/first_popup_widget.dart';
import '/rpp/main_r_p_p/sucess_opengate/sucess_opengate_widget.dart';
import '/utils/navbar_widget/navbar_widget_widget.dart';
import 'dart:ui';
import 'legal_page_widget.dart' show LegalPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LegalPageModel extends FlutterFlowModel<LegalPageWidget> {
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
