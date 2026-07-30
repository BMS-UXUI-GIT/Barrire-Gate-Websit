import '/allcar/non/buttonsheet_menu_add_carmotorcicle/buttonsheet_menu_add_carmotorcicle_widget.dart';
import '/allcar/non/item_externalvehicle_widget/item_externalvehicle_widget_widget.dart';
import '/allcar/widget/buttonsheet_info_projact_widget/buttonsheet_info_projact_widget_widget.dart';
import '/allcar/widget/item_residents_cars_widget/item_residents_cars_widget_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/utils/header_widget/header_widget_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'my_project_list_widget_copy_widget.dart'
    show MyProjectListWidgetCopyWidget;
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyProjectListWidgetCopyModel
    extends FlutterFlowModel<MyProjectListWidgetCopyWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for header_widget component.
  late HeaderWidgetModel headerWidgetModel;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for item_residents_cars_widget component.
  late ItemResidentsCarsWidgetModel itemResidentsCarsWidgetModel1;
  // Model for item_residents_cars_widget component.
  late ItemResidentsCarsWidgetModel itemResidentsCarsWidgetModel2;
  // Model for item_residents_cars_widget component.
  late ItemResidentsCarsWidgetModel itemResidentsCarsWidgetModel3;
  // Model for item_externalvehicle_widget component.
  late ItemExternalvehicleWidgetModel itemExternalvehicleWidgetModel1;
  DateTime? datePicked;
  // Model for item_externalvehicle_widget component.
  late ItemExternalvehicleWidgetModel itemExternalvehicleWidgetModel2;
  // State field(s) for Switch widget.
  bool? switchValue;

  @override
  void initState(BuildContext context) {
    headerWidgetModel = createModel(context, () => HeaderWidgetModel());
    itemResidentsCarsWidgetModel1 =
        createModel(context, () => ItemResidentsCarsWidgetModel());
    itemResidentsCarsWidgetModel2 =
        createModel(context, () => ItemResidentsCarsWidgetModel());
    itemResidentsCarsWidgetModel3 =
        createModel(context, () => ItemResidentsCarsWidgetModel());
    itemExternalvehicleWidgetModel1 =
        createModel(context, () => ItemExternalvehicleWidgetModel());
    itemExternalvehicleWidgetModel2 =
        createModel(context, () => ItemExternalvehicleWidgetModel());
  }

  @override
  void dispose() {
    headerWidgetModel.dispose();
    tabBarController?.dispose();
    itemResidentsCarsWidgetModel1.dispose();
    itemResidentsCarsWidgetModel2.dispose();
    itemResidentsCarsWidgetModel3.dispose();
    itemExternalvehicleWidgetModel1.dispose();
    itemExternalvehicleWidgetModel2.dispose();
  }
}
