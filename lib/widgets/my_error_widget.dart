import 'package:flutter/material.dart';
import '../constants/my_app_icons.dart';

class MyErrorWidget extends StatelessWidget {
  const MyErrorWidget(
      {super.key, required this.errorText, required this.retryFunction});
  final String errorText;
  final Function retryFunction;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            MyAppIcons.error,
            color: Colors.red,
            size: 50.0,
          ),
          SizedBox(
            height: 20.0,
          ),
          Text(
            errorText,
            style: const TextStyle(
              fontSize: 16.0,
              color: Colors.red,
            ),
          ),
          const SizedBox(
            height: 10.0,
          ),
          ElevatedButton(
            onPressed: () {
              retryFunction();
            },
            child: const Text(
              "Retry",
              style: TextStyle(fontSize: 16.0, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
