import 'package:flutter/material.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:metaposkds/constant/color_Utils.dart';

class OrderBumped extends StatelessWidget {
  final VoidCallback onBack;

  const OrderBumped({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorUtils.white,
        title: TextWidget(
          title: 'Order Bumped',
          fontSize: 18,
          textColor: ColorUtils.black,
          fontWeight: FontWeight.bold,
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ColorUtils.black),
          onPressed: onBack,
        ),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: onBack,
          child: Text("Back to Messaging"),
        ),
      ),
    );
  }
}
