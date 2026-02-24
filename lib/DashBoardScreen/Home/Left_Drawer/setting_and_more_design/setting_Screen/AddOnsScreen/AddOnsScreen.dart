import 'package:flutter/cupertino.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:flutter/material.dart';
class AddOnsScreen extends StatefulWidget {
  const AddOnsScreen({super.key});

  @override
  State<AddOnsScreen> createState() => _AddOnsScreenState();
}

class _AddOnsScreenState extends State<AddOnsScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: TextWidget(
          title: 'Add-ons',
          textAlign: TextAlign.start,
          fontSize: 30,
          textColor: ColorUtils.grey.withOpacity(0.86),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
