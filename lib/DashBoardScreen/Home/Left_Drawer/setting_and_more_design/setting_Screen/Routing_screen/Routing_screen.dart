import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:flutter/material.dart';

class RoutingScreen extends StatefulWidget {
  const RoutingScreen({super.key});

  @override
  State<RoutingScreen> createState() => _RoutingScreenState();
}

class _RoutingScreenState extends State<RoutingScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: TextWidget(
          title: 'Routing',
          textAlign: TextAlign.start,
          fontSize: 30,
          textColor: ColorUtils.grey.withOpacity(0.86),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
