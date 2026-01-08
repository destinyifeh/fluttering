import 'package:flutter/material.dart';

class PlaceholderWidget extends StatelessWidget {
  final String? title;
  const PlaceholderWidget({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(title ?? "Coming soon"));
  }
}
