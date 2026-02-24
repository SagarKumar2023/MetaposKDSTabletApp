import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:flutter/material.dart';

class GeneralScreen extends StatefulWidget {
  const GeneralScreen({super.key});

  @override
  State<GeneralScreen> createState() => _GeneralScreenState();
}

class _GeneralScreenState extends State<GeneralScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: TextWidget(
          title: 'General',
          textAlign: TextAlign.start,
          fontSize: 30,
          textColor: ColorUtils.grey.withOpacity(0.86),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
