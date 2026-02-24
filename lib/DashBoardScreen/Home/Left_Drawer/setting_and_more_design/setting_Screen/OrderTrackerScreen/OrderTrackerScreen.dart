import 'package:flutter/cupertino.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:flutter/material.dart';
class OrderTrackerScreen extends StatefulWidget {
  const OrderTrackerScreen({super.key});

  @override
  State<OrderTrackerScreen> createState() => _OrderTrackerScreenState();
}

class _OrderTrackerScreenState extends State<OrderTrackerScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: TextWidget(
          title: 'Order Tracker',
          textAlign: TextAlign.start,
          fontSize: 30,
          textColor: ColorUtils.grey.withOpacity(0.86),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
