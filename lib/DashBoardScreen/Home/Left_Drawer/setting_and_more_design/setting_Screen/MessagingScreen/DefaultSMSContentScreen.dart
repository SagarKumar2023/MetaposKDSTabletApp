import 'package:flutter/material.dart';

class DefaultSMSContentScreen extends StatelessWidget {
  final VoidCallback onBack;

  const DefaultSMSContentScreen({Key? key, required this.onBack}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("Edit your SMS content here"),
    );
  }
}
