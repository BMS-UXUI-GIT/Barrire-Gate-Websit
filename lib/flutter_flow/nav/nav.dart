import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => appStateNotifier.showSplashImage
          ? Builder(
              builder: (context) => Container(
                color: Colors.transparent,
                child: Center(
                  child: Image.asset(
                    'assets/images/logo_vnus_se.png',
                    width: 250.0,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            )
          : LoginListViewWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.showSplashImage
              ? Builder(
                  builder: (context) => Container(
                    color: Colors.transparent,
                    child: Center(
                      child: Image.asset(
                        'assets/images/logo_vnus_se.png',
                        width: 250.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                )
              : LoginListViewWidget(),
        ),
        FFRoute(
          name: LoginListViewWidget.routeName,
          path: LoginListViewWidget.routePath,
          builder: (context, params) => LoginListViewWidget(),
        ),
        FFRoute(
          name: HomeListViewWidget.routeName,
          path: HomeListViewWidget.routePath,
          builder: (context, params) => HomeListViewWidget(),
        ),
        FFRoute(
          name: CheckInfomationListViewWidget.routeName,
          path: CheckInfomationListViewWidget.routePath,
          builder: (context, params) => CheckInfomationListViewWidget(),
        ),
        FFRoute(
          name: MyProjectListWidgetWidget.routeName,
          path: MyProjectListWidgetWidget.routePath,
          builder: (context, params) => MyProjectListWidgetWidget(),
        ),
        FFRoute(
          name: RegisterExternalPersonViewWidget.routeName,
          path: RegisterExternalPersonViewWidget.routePath,
          builder: (context, params) => RegisterExternalPersonViewWidget(),
        ),
        FFRoute(
          name: RegisterCarmotorcicleListViewWidget.routeName,
          path: RegisterCarmotorcicleListViewWidget.routePath,
          builder: (context, params) => RegisterCarmotorcicleListViewWidget(),
        ),
        FFRoute(
          name: CardetailWidget.routeName,
          path: CardetailWidget.routePath,
          builder: (context, params) => CardetailWidget(),
        ),
        FFRoute(
          name: CarExternalPersonWidget.routeName,
          path: CarExternalPersonWidget.routePath,
          builder: (context, params) => CarExternalPersonWidget(),
        ),
        FFRoute(
          name: NotifyWidget.routeName,
          path: NotifyWidget.routePath,
          builder: (context, params) => NotifyWidget(),
        ),
        FFRoute(
          name: MeListViewWidget.routeName,
          path: MeListViewWidget.routePath,
          builder: (context, params) => MeListViewWidget(),
        ),
        FFRoute(
          name: ProfileListViewWidget.routeName,
          path: ProfileListViewWidget.routePath,
          builder: (context, params) => ProfileListViewWidget(),
        ),
        FFRoute(
          name: ChangepasswordWidget.routeName,
          path: ChangepasswordWidget.routePath,
          builder: (context, params) => ChangepasswordWidget(),
        ),
        FFRoute(
          name: PadpaWidget.routeName,
          path: PadpaWidget.routePath,
          builder: (context, params) => PadpaWidget(),
        ),
        FFRoute(
          name: CarExternalPersonHistotyWidget.routeName,
          path: CarExternalPersonHistotyWidget.routePath,
          builder: (context, params) => CarExternalPersonHistotyWidget(),
        ),
        FFRoute(
          name: RegisterReverseExternalPersonViewWidget.routeName,
          path: RegisterReverseExternalPersonViewWidget.routePath,
          builder: (context, params) =>
              RegisterReverseExternalPersonViewWidget(),
        ),
        FFRoute(
          name: SigninWidget.routeName,
          path: SigninWidget.routePath,
          builder: (context, params) => SigninWidget(),
        ),
        FFRoute(
          name: PdpaWidget.routeName,
          path: PdpaWidget.routePath,
          builder: (context, params) => PdpaWidget(),
        ),
        FFRoute(
          name: SignupWidget.routeName,
          path: SignupWidget.routePath,
          builder: (context, params) => SignupWidget(),
        ),
        FFRoute(
          name: HomeRPPWidget.routeName,
          path: HomeRPPWidget.routePath,
          builder: (context, params) => HomeRPPWidget(),
        ),
        FFRoute(
          name: MeRPPListViewWidget.routeName,
          path: MeRPPListViewWidget.routePath,
          builder: (context, params) => MeRPPListViewWidget(),
        ),
        FFRoute(
          name: ExternalvehicleregistrationWidget.routeName,
          path: ExternalvehicleregistrationWidget.routePath,
          builder: (context, params) => ExternalvehicleregistrationWidget(),
        ),
        FFRoute(
          name: CheckInfomationExternalvehicleregistrationWidget.routeName,
          path: CheckInfomationExternalvehicleregistrationWidget.routePath,
          builder: (context, params) =>
              CheckInfomationExternalvehicleregistrationWidget(),
        ),
        FFRoute(
          name: ScanQRCodeWidget.routeName,
          path: ScanQRCodeWidget.routePath,
          builder: (context, params) => ScanQRCodeWidget(),
        ),
        FFRoute(
          name: CheckpointListRPPListViewWidget.routeName,
          path: CheckpointListRPPListViewWidget.routePath,
          builder: (context, params) => CheckpointListRPPListViewWidget(),
        ),
        FFRoute(
          name: ScanQRCodeCheckpionWidget.routeName,
          path: ScanQRCodeCheckpionWidget.routePath,
          builder: (context, params) => ScanQRCodeCheckpionWidget(),
        ),
        FFRoute(
          name: AddCheckpionListViewWidget.routeName,
          path: AddCheckpionListViewWidget.routePath,
          builder: (context, params) => AddCheckpionListViewWidget(),
        ),
        FFRoute(
          name: VisitorcarregistrationWidget.routeName,
          path: VisitorcarregistrationWidget.routePath,
          builder: (context, params) => VisitorcarregistrationWidget(),
        ),
        FFRoute(
          name: AiWidget.routeName,
          path: AiWidget.routePath,
          builder: (context, params) => AiWidget(),
        ),
        FFRoute(
          name: ChatBotWidget.routeName,
          path: ChatBotWidget.routePath,
          builder: (context, params) => ChatBotWidget(),
        ),
        FFRoute(
          name: ScanQRMeetingWidget.routeName,
          path: ScanQRMeetingWidget.routePath,
          builder: (context, params) => ScanQRMeetingWidget(),
        ),
        FFRoute(
          name: MeetingDetailesWidget.routeName,
          path: MeetingDetailesWidget.routePath,
          builder: (context, params) => MeetingDetailesWidget(),
        ),
        FFRoute(
          name: NotifyRPPWidget.routeName,
          path: NotifyRPPWidget.routePath,
          builder: (context, params) => NotifyRPPWidget(),
        ),
        FFRoute(
          name: InputWidget.routeName,
          path: InputWidget.routePath,
          builder: (context, params) => InputWidget(),
        ),
        FFRoute(
          name: TakePictureWidget.routeName,
          path: TakePictureWidget.routePath,
          builder: (context, params) => TakePictureWidget(),
        ),
        FFRoute(
          name: OutputWidget.routeName,
          path: OutputWidget.routePath,
          builder: (context, params) => OutputWidget(),
        ),
        FFRoute(
          name: NotifyOpencloseWidget.routeName,
          path: NotifyOpencloseWidget.routePath,
          builder: (context, params) => NotifyOpencloseWidget(),
        ),
        FFRoute(
          name: ChatbotRPPWidget.routeName,
          path: ChatbotRPPWidget.routePath,
          builder: (context, params) => ChatbotRPPWidget(),
        ),
        FFRoute(
          name: MeetWidget.routeName,
          path: MeetWidget.routePath,
          builder: (context, params) => MeetWidget(),
        ),
        FFRoute(
          name: HomeNewsWidget.routeName,
          path: HomeNewsWidget.routePath,
          builder: (context, params) => HomeNewsWidget(),
        ),
        FFRoute(
          name: PreviewPostWidget.routeName,
          path: PreviewPostWidget.routePath,
          builder: (context, params) => PreviewPostWidget(),
        ),
        FFRoute(
          name: ConfirmOTPWidget.routeName,
          path: ConfirmOTPWidget.routePath,
          builder: (context, params) => ConfirmOTPWidget(),
        ),
        FFRoute(
          name: PINCodeWidget.routeName,
          path: PINCodeWidget.routePath,
          builder: (context, params) => PINCodeWidget(),
        ),
        FFRoute(
          name: ConfirmDataWidget.routeName,
          path: ConfirmDataWidget.routePath,
          builder: (context, params) => ConfirmDataWidget(),
        ),
        FFRoute(
          name: FamilyMemberWidget.routeName,
          path: FamilyMemberWidget.routePath,
          builder: (context, params) => FamilyMemberWidget(),
        ),
        FFRoute(
          name: AddHomememberWidget.routeName,
          path: AddHomememberWidget.routePath,
          builder: (context, params) => AddHomememberWidget(),
        ),
        FFRoute(
          name: DataHomememberWidget.routeName,
          path: DataHomememberWidget.routePath,
          builder: (context, params) => DataHomememberWidget(),
        ),
        FFRoute(
          name: MyProjectListWidgetCopyWidget.routeName,
          path: MyProjectListWidgetCopyWidget.routePath,
          builder: (context, params) => MyProjectListWidgetCopyWidget(),
        ),
        FFRoute(
          name: MotorcidetailWidget.routeName,
          path: MotorcidetailWidget.routePath,
          builder: (context, params) => MotorcidetailWidget(),
        ),
        FFRoute(
          name: ConfirmPINWidget.routeName,
          path: ConfirmPINWidget.routePath,
          builder: (context, params) => ConfirmPINWidget(),
        ),
        FFRoute(
          name: PostPreviewWidget.routeName,
          path: PostPreviewWidget.routePath,
          builder: (context, params) => PostPreviewWidget(),
        ),
        FFRoute(
          name: CctvWidget.routeName,
          path: CctvWidget.routePath,
          builder: (context, params) => CctvWidget(),
        ),
        FFRoute(
          name: NoInternetWidget.routeName,
          path: NoInternetWidget.routePath,
          builder: (context, params) => NoInternetWidget(),
        ),
        FFRoute(
          name: ParcelWidget.routeName,
          path: ParcelWidget.routePath,
          builder: (context, params) => ParcelWidget(),
        ),
        FFRoute(
          name: InputCopyWidget.routeName,
          path: InputCopyWidget.routePath,
          builder: (context, params) => InputCopyWidget(),
        ),
        FFRoute(
          name: AddParcelWidget.routeName,
          path: AddParcelWidget.routePath,
          builder: (context, params) => AddParcelWidget(),
        ),
        FFRoute(
          name: ChatBotAfterCallWidget.routeName,
          path: ChatBotAfterCallWidget.routePath,
          builder: (context, params) => ChatBotAfterCallWidget(),
        ),
        FFRoute(
          name: SmartControlWidget.routeName,
          path: SmartControlWidget.routePath,
          builder: (context, params) => SmartControlWidget(),
        ),
        FFRoute(
          name: RemoteControlWidget.routeName,
          path: RemoteControlWidget.routePath,
          builder: (context, params) => RemoteControlWidget(),
        ),
        FFRoute(
          name: LegalPageWidget.routeName,
          path: LegalPageWidget.routePath,
          builder: (context, params) => LegalPageWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
