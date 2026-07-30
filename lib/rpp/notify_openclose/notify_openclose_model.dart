import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/rpp/widget/confirm_close/confirm_close_widget.dart';
import '/rpp/widget/confirm_open/confirm_open_widget.dart';
import '/rpp/widget/photo_carcard/photo_carcard_widget.dart';
import '/rpp/widget/photo_profile/photo_profile_widget.dart';
import '/utils/header_widget/header_widget_widget.dart';
import 'dart:ui';
import 'notify_openclose_widget.dart' show NotifyOpencloseWidget;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NotifyOpencloseModel extends FlutterFlowModel<NotifyOpencloseWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for header_widget component.
  late HeaderWidgetModel headerWidgetModel;

  @override
  void initState(BuildContext context) {
    headerWidgetModel = createModel(context, () => HeaderWidgetModel());
  }

  @override
  void dispose() {
    headerWidgetModel.dispose();
  }
}
