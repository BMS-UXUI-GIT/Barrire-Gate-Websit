import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/rpp/parcel/non_rec_pc/non_rec_pc_widget.dart';
import '/rpp/parcel/rec_pc/rec_pc_widget.dart';
import '/utils/header_widget/header_widget_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'parcel_widget.dart' show ParcelWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ParcelModel extends FlutterFlowModel<ParcelWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for header_widget component.
  late HeaderWidgetModel headerWidgetModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for rec_pc component.
  late RecPcModel recPcModel1;
  // Model for non_rec_pc component.
  late NonRecPcModel nonRecPcModel1;
  // Model for non_rec_pc component.
  late NonRecPcModel nonRecPcModel2;
  // Model for rec_pc component.
  late RecPcModel recPcModel2;

  @override
  void initState(BuildContext context) {
    headerWidgetModel = createModel(context, () => HeaderWidgetModel());
    recPcModel1 = createModel(context, () => RecPcModel());
    nonRecPcModel1 = createModel(context, () => NonRecPcModel());
    nonRecPcModel2 = createModel(context, () => NonRecPcModel());
    recPcModel2 = createModel(context, () => RecPcModel());
  }

  @override
  void dispose() {
    headerWidgetModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    tabBarController?.dispose();
    recPcModel1.dispose();
    nonRecPcModel1.dispose();
    nonRecPcModel2.dispose();
    recPcModel2.dispose();
  }
}
