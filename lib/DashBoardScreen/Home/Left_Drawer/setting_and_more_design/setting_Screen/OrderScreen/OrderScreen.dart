import 'package:flutter/cupertino.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:flutter/material.dart';
class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  bool hideActionButtonSwitched = false;
  bool hideEmployeeNameSwitched = false;
  bool strikeThroughSwitched = false;
  bool combineOrderSwitched = false;
  bool clearOrderSwitched = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffd6dbdf),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(
                  top: 18,bottom: 15,left: 10,right: 10
              ),
              color: ColorUtils.white,
              child: Center(
                child: TextWidget(
                  title: 'Orders',
                  textAlign: TextAlign.start,
                  fontSize: 18,
                  textColor: ColorUtils.grey.withOpacity(0.86),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        title: 'order options'.toUpperCase(),
                        textAlign: TextAlign.start,
                        fontSize: 14,
                        textColor: ColorUtils.black.withOpacity(0.7),
                        fontWeight: FontWeight.w600,
                      ),
                      if (!hideActionButtonSwitched)
                        TextWidget(
                        title: 'SAGAR KUMAR'.toUpperCase(),
                        textAlign: TextAlign.start,
                        fontSize: 14,
                        textColor: ColorUtils.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  VerticalSpace(height: 5),
                  Container(
                    padding: EdgeInsets.only(left: 15,top: 15,bottom: 15,right: 5),
                    decoration: BoxDecoration(
                      color: ColorUtils.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                          TextWidget(
                            title: 'Hide Action Button & Order Type',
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
                            value: hideActionButtonSwitched,
                            onChanged: (bool newValue) {
                              setState(() {
                                hideActionButtonSwitched = newValue;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerticalSpace(height: 10),
                  TextWidget(
                      title: 'While this saves space, we strongly recommanded leaving this opton turned off, as the \"Hold,\" \"Print\" & tickets organization functionalities are accessible only through this button.',
                      textAlign: TextAlign.start,
                      fontSize: 13,
                      textColor: ColorUtils.black,
                      fontWeight: FontWeight.w300,
                  ),
                  VerticalSpace(height: 20),
                  Container(
                    padding: EdgeInsets.only(left: 15,top: 15,bottom: 15,right: 5),
                    decoration: BoxDecoration(
                      color: ColorUtils.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            TextWidget(
                              title: 'Hide Employee Name',
                              textAlign: TextAlign.center,
                              fontSize: 14,
                              textColor: ColorUtils.black.withOpacity(0.9),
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
                                value: hideEmployeeNameSwitched,
                                onChanged: (bool newValue) {
                                  setState(() {
                                    hideEmployeeNameSwitched = newValue;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 15),
                          height: 1,
                          color: ColorUtils.grey.withOpacity(0.2),
                        ),
                        VerticalSpace(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            TextWidget(
                              title: 'Item Display Options',
                              textAlign: TextAlign.center,
                              fontSize: 14,
                              textColor: ColorUtils.black.withOpacity(0.9),
                              fontWeight: FontWeight.w500,
                            ),
                           Row(
                             crossAxisAlignment: CrossAxisAlignment.end,
                             children: [
                               TextWidget(
                                 title: 'Single Line Per Item',
                                 textAlign: TextAlign.center,
                                 fontSize: 13,
                                 textColor: ColorUtils.black.withOpacity(0.5),
                                 fontWeight: FontWeight.bold,
                               ),
                               Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                             ],
                           )
                          ],
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 15),
                          height: 1,
                          color: ColorUtils.grey.withOpacity(0.2),
                        ),
                        const VerticalSpace(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            TextWidget(
                              title: 'Strike through Individual Modifiers',
                              textAlign: TextAlign.center,
                              fontSize: 14,
                              textColor: ColorUtils.black.withOpacity(0.9),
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
                                value: strikeThroughSwitched,
                                onChanged: (bool newValue) {
                                  setState(() {
                                    strikeThroughSwitched = newValue;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 15),
                          height: 1,
                          color: ColorUtils.grey.withOpacity(0.2),
                        ),
                        const VerticalSpace(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            TextWidget(
                              title: 'Combine Orders',
                              textAlign: TextAlign.center,
                              fontSize: 14,
                              textColor: ColorUtils.black.withOpacity(0.9),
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
                                value: combineOrderSwitched,
                                onChanged: (bool newValue) {
                                  setState(() {
                                    combineOrderSwitched = newValue;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  VerticalSpace(height: 10),
                  TextWidget(
                    title: '\"Combine Orders\" are applied when customer name is identical & placed under 5 minutes apart',
                    textAlign: TextAlign.start,
                    fontSize: 13,
                    textColor: ColorUtils.black,
                    fontWeight: FontWeight.w300,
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
                                title: 'Auto Clear Orders',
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
                                  value: clearOrderSwitched,
                                  onChanged: (bool newValue) {
                                    setState(() {
                                      clearOrderSwitched = newValue;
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
                                title: 'Auto Clear Orders At',
                                textAlign: TextAlign.start,
                                fontSize: 14,
                                textColor: ColorUtils.black,
                                fontWeight: FontWeight.w500,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  TextWidget(
                                    title: '12:00 AM',
                                    textAlign: TextAlign.start,
                                    fontSize: 14,
                                    textColor: ColorUtils.black.withOpacity(0.5),
                                    fontWeight: FontWeight.bold,
                                  ),
                                  Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.4),)
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
