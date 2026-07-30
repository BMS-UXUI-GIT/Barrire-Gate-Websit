import '/allcar/widget/buttonsheet_info_projact_widget/buttonsheet_info_projact_widget_widget.dart';
import '/allcar/widget/item_residents_cars_widget/item_residents_cars_widget_widget.dart';
import '/allcar/widget/item_residents_motorcicle_widget/item_residents_motorcicle_widget_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/utils/header_widget/header_widget_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'my_project_list_widget_widget.dart' show MyProjectListWidgetWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyProjectListWidgetModel
    extends FlutterFlowModel<MyProjectListWidgetWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for header_widget component.
  late HeaderWidgetModel headerWidgetModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController1;

  // Model for item_residents_cars_widget component.
  late ItemResidentsCarsWidgetModel itemResidentsCarsWidgetModel1;
  // Model for item_residents_cars_widget component.
  late ItemResidentsCarsWidgetModel itemResidentsCarsWidgetModel2;
  // Model for item_residents_cars_widget component.
  late ItemResidentsCarsWidgetModel itemResidentsCarsWidgetModel3;
  // Model for item_residents_cars_widget component.
  late ItemResidentsCarsWidgetModel itemResidentsCarsWidgetModel4;
  // Model for item_residents_cars_widget component.
  late ItemResidentsCarsWidgetModel itemResidentsCarsWidgetModel5;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController2;

  // Model for item_residents_motorcicle_widget component.
  late ItemResidentsMotorcicleWidgetModel itemResidentsMotorcicleWidgetModel1;
  // Model for item_residents_motorcicle_widget component.
  late ItemResidentsMotorcicleWidgetModel itemResidentsMotorcicleWidgetModel2;
  // Model for item_residents_motorcicle_widget component.
  late ItemResidentsMotorcicleWidgetModel itemResidentsMotorcicleWidgetModel3;
  // Model for item_residents_motorcicle_widget component.
  late ItemResidentsMotorcicleWidgetModel itemResidentsMotorcicleWidgetModel4;
  // Model for item_residents_motorcicle_widget component.
  late ItemResidentsMotorcicleWidgetModel itemResidentsMotorcicleWidgetModel5;

  @override
  void initState(BuildContext context) {
    headerWidgetModel = createModel(context, () => HeaderWidgetModel());
    itemResidentsCarsWidgetModel1 =
        createModel(context, () => ItemResidentsCarsWidgetModel());
    itemResidentsCarsWidgetModel2 =
        createModel(context, () => ItemResidentsCarsWidgetModel());
    itemResidentsCarsWidgetModel3 =
        createModel(context, () => ItemResidentsCarsWidgetModel());
    itemResidentsCarsWidgetModel4 =
        createModel(context, () => ItemResidentsCarsWidgetModel());
    itemResidentsCarsWidgetModel5 =
        createModel(context, () => ItemResidentsCarsWidgetModel());
    itemResidentsMotorcicleWidgetModel1 =
        createModel(context, () => ItemResidentsMotorcicleWidgetModel());
    itemResidentsMotorcicleWidgetModel2 =
        createModel(context, () => ItemResidentsMotorcicleWidgetModel());
    itemResidentsMotorcicleWidgetModel3 =
        createModel(context, () => ItemResidentsMotorcicleWidgetModel());
    itemResidentsMotorcicleWidgetModel4 =
        createModel(context, () => ItemResidentsMotorcicleWidgetModel());
    itemResidentsMotorcicleWidgetModel5 =
        createModel(context, () => ItemResidentsMotorcicleWidgetModel());
  }

  @override
  void dispose() {
    headerWidgetModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    expandableExpandableController1.dispose();
    itemResidentsCarsWidgetModel1.dispose();
    itemResidentsCarsWidgetModel2.dispose();
    itemResidentsCarsWidgetModel3.dispose();
    itemResidentsCarsWidgetModel4.dispose();
    itemResidentsCarsWidgetModel5.dispose();
    expandableExpandableController2.dispose();
    itemResidentsMotorcicleWidgetModel1.dispose();
    itemResidentsMotorcicleWidgetModel2.dispose();
    itemResidentsMotorcicleWidgetModel3.dispose();
    itemResidentsMotorcicleWidgetModel4.dispose();
    itemResidentsMotorcicleWidgetModel5.dispose();
  }
}
