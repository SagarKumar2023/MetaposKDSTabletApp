import 'package:flutter/material.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:metaposkds/constant/color_Utils.dart';

class OrderReady extends StatefulWidget {
  final VoidCallback onBack;

  const OrderReady({super.key, required this.onBack});

  @override
  State<OrderReady> createState() => _OrderReadyState();
}

class _OrderReadyState extends State<OrderReady> {
  bool orderReadySwitched = false;
  bool forHereSwitched = false;
  bool forHereIncludeSwitched = false;
  bool driveThroughSwitched = false;
  bool driveThroughIncludeSwitched = false;



  @override
    Widget build(BuildContext context) {
      return Container(
        color: Color(0xffd6dbdf),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(top: 18, bottom: 15, left: 10, right: 10),
                color: ColorUtils.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: widget.onBack,
                      child: Image(
                        image: AssetImage("assets/icons/arrow_back.png"),
                        height: 30,
                      ),
                    ),
                    TextWidget(
                      title: 'Order is ready for Pickup SMS',
                      textAlign: TextAlign.start,
                      fontSize: 16,
                      textColor: ColorUtils.grey.withOpacity(0.86),
                      fontWeight: FontWeight.bold,
                    ),
                    Container(width: 50),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: ColorUtils.white,
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'Order is Ready for pickup SMS',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(
                                  height: 20,
                                  child: Switch(
                                    trackOutlineColor:
                                    const WidgetStatePropertyAll(Colors.transparent),
                                    activeColor: Colors.white,
                                    inactiveThumbColor: Colors.white,
                                    inactiveTrackColor: Colors.blue.withOpacity(0.5),
                                    activeTrackColor: Colors.blue,
                                    value: orderReadySwitched,
                                    onChanged: (bool newValue) {
                                      setState(() {
                                        orderReadySwitched = newValue;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            height: 1,
                            margin: EdgeInsets.only(left: 12),
                            color: ColorUtils.grey.withOpacity(0.4),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'Default SMS Content',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    TextWidget(
                                      title: 'Default',
                                      textAlign: TextAlign.start,
                                      fontSize: 14,
                                      textColor: ColorUtils.black.withOpacity(0.5),
                                      fontWeight: FontWeight.bold,
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.4),size: 15,)
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    VerticalSpace(height: 5),
                    Visibility(
                      visible: orderReadySwitched,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          VerticalSpace(height: 5),
                          TextWidget(
                            title: 'Important: Text notifications are billed at \$0.0075 USD per message. You will be charged monthly for text usage on top of your Fresh KDS subscription.',
                            textAlign: TextAlign.start,
                            fontSize: 13,
                            textColor: ColorUtils.black,
                            fontWeight: FontWeight.w300,
                          ),
                          VerticalSpace(height: 20),
                          TextWidget(
                            title: 'send for order type'.toUpperCase(),
                            textAlign: TextAlign.start,
                            fontSize: 14,
                            textColor: ColorUtils.black.withOpacity(0.7),
                            fontWeight: FontWeight.w600,
                          ),
                          VerticalSpace(height: 5),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: ColorUtils.white,
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextWidget(
                                        title: 'For Here',
                                        textAlign: TextAlign.start,
                                        fontSize: 14,
                                        textColor: ColorUtils.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      SizedBox(
                                        height: 20,
                                        child: Switch(
                                          trackOutlineColor:
                                          const WidgetStatePropertyAll(Colors.transparent),
                                          activeColor: Colors.white,
                                          inactiveThumbColor: Colors.white,
                                          inactiveTrackColor: Colors.blue.withOpacity(0.5),
                                          activeTrackColor: Colors.blue,
                                          value: forHereSwitched,
                                          onChanged: (bool newValue) {
                                            setState(() {
                                              forHereSwitched = newValue;
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 1,
                                  margin: EdgeInsets.only(left: 12),
                                  color: ColorUtils.grey.withOpacity(0.4),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextWidget(
                                        title: 'Include \"I\'m Here !\" Link',
                                        textAlign: TextAlign.start,
                                        fontSize: 14,
                                        textColor: ColorUtils.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      SizedBox(
                                        height: 20,
                                        child: Switch(
                                          trackOutlineColor:
                                          const WidgetStatePropertyAll(Colors.transparent),
                                          activeColor: Colors.white,
                                          inactiveThumbColor: Colors.white,
                                          inactiveTrackColor: Colors.blue.withOpacity(0.5),
                                          activeTrackColor: Colors.blue,
                                          value: forHereIncludeSwitched,
                                          onChanged: (bool newValue) {
                                            setState(() {
                                              forHereIncludeSwitched = newValue;
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 1,
                                  margin: EdgeInsets.only(left: 12),
                                  color: ColorUtils.grey.withOpacity(0.4),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextWidget(
                                        title: 'SMS Content',
                                        textAlign: TextAlign.start,
                                        fontSize: 14,
                                        textColor: ColorUtils.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          TextWidget(
                                            title: 'Default',
                                            textAlign: TextAlign.start,
                                            fontSize: 14,
                                            textColor: ColorUtils.black.withOpacity(0.5),
                                            fontWeight: FontWeight.bold,
                                          ),
                                          Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.4),size: 15,)
                                        ],
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          VerticalSpace(height: 20),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: ColorUtils.white,
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextWidget(
                                        title: 'Drive Thru',
                                        textAlign: TextAlign.start,
                                        fontSize: 14,
                                        textColor: ColorUtils.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      SizedBox(
                                        height: 20,
                                        child: Switch(
                                          trackOutlineColor:
                                          const WidgetStatePropertyAll(Colors.transparent),
                                          activeColor: Colors.white,
                                          inactiveThumbColor: Colors.white,
                                          inactiveTrackColor: Colors.blue.withOpacity(0.5),
                                          activeTrackColor: Colors.blue,
                                          value: driveThroughSwitched,
                                          onChanged: (bool newValue) {
                                            setState(() {
                                              driveThroughSwitched = newValue;
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 1,
                                  margin: EdgeInsets.only(left: 12),
                                  color: ColorUtils.grey.withOpacity(0.4),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextWidget(
                                        title: 'Include \"I\'m Here !\" Link',
                                        textAlign: TextAlign.start,
                                        fontSize: 14,
                                        textColor: ColorUtils.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      SizedBox(
                                        height: 20,
                                        child: Switch(
                                          trackOutlineColor:
                                          const WidgetStatePropertyAll(Colors.transparent),
                                          activeColor: Colors.white,
                                          inactiveThumbColor: Colors.white,
                                          inactiveTrackColor: Colors.blue.withOpacity(0.5),
                                          activeTrackColor: Colors.blue,
                                          value: driveThroughIncludeSwitched,
                                          onChanged: (bool newValue) {
                                            setState(() {
                                              driveThroughIncludeSwitched = newValue;
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 1,
                                  margin: EdgeInsets.only(left: 12),
                                  color: ColorUtils.grey.withOpacity(0.4),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextWidget(
                                        title: 'SMS Content',
                                        textAlign: TextAlign.start,
                                        fontSize: 14,
                                        textColor: ColorUtils.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          TextWidget(
                                            title: 'Default',
                                            textAlign: TextAlign.start,
                                            fontSize: 14,
                                            textColor: ColorUtils.black.withOpacity(0.5),
                                            fontWeight: FontWeight.bold,
                                          ),
                                          Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.4),size: 15,)
                                        ],
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
  }
}
