import 'package:flutter/material.dart';

class NavigationService {
  late GlobalKey<NavigatorState> navigationKey;

  NavigationService() {
    navigationKey = GlobalKey<NavigatorState>();
  }

  navigate(Widget widget) {
    // final navigator = navigationKey.currentState!;
    // navigator.push(MaterialPageRoute(builder: (context) => widget));
    // or
    navigationKey.currentState
        ?.push(MaterialPageRoute(builder: (context) => widget));
  }

  navigateReplace(Widget widget) {
    navigationKey.currentState
        ?.pushReplacement(MaterialPageRoute(builder: (context) => widget));
  }

  Future<void> showDialog(BuildContext? context, Widget dialog) async {
    await showAdaptiveDialog(
      barrierDismissible: true,
      context: context ?? navigationKey.currentContext!,
      builder: (context) => dialog,
    );
  }

  void showSnackbar({required String message}) {
    final context = navigationKey.currentContext!;

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    final snackBar = SnackBar(
      content: Text(
        message,
        style: TextStyle(color: Colors.black, fontSize: 16.0),
      ),
      duration: Duration(seconds: 2),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
