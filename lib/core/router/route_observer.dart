import 'package:flutter/widgets.dart';

/// Shared observer used by the day arc (to dismiss its chip when a new route
/// opens) and by Today (to wait for an add flow to pop before celebrating).
final RouteObserver<ModalRoute<dynamic>> appRouteObserver =
    RouteObserver<ModalRoute<dynamic>>();
