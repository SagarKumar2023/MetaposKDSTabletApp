import 'package:flutter/material.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:metaposkds/constant/color_Utils.dart';

class LabelPrinter extends StatefulWidget {
  final VoidCallback onBack;

  const LabelPrinter({super.key, required this.onBack});

  @override
  State<LabelPrinter> createState() => _LabelPrinterState();
}

class _LabelPrinterState extends State<LabelPrinter> {

  Map<String, bool> switchValues = {
    "Enable Automatic Printing ": false,
    "For Here": false,
    "Drive Thrus": false,
    "Curb Side": false,
    "TOGO": false,
    "Delivery": false,
    "Pickup": false,
  };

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
                    child: TextWidget(
                      title: 'Cancel',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.green.withOpacity(0.86),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('50J175643775438',style: TextStyle(fontWeight: FontWeight.bold),),
                  GestureDetector(
                    onTap: widget.onBack,
                    child: TextWidget(
                      title: 'Update',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.green.withOpacity(0.86),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  VerticalSpace(height: 5),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        // showLabelPrinter = true;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(left: 15, top: 15, bottom: 15, right: 5),
                      decoration: BoxDecoration(
                        color: ColorUtils.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextWidget(
                            title: 'Printer Name',
                            textAlign: TextAlign.start,
                            fontSize: 14,
                            textColor: ColorUtils.black,
                            fontWeight: FontWeight.w500,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('50J175643775438',style: TextStyle(fontWeight: FontWeight.w500,color: ColorUtils.black.withOpacity(0.5)),),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: ColorUtils.black.withOpacity(0.7),
                                size: 15,
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  VerticalSpace(height: 10),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: ColorUtils.white
                    ),
                    child: Column(
                      children: switchValues.keys.map((option) {
                        return Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                TextWidget(
                                  title: option,
                                  textAlign: TextAlign.center,
                                  fontSize: 16,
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
                                    value: switchValues[option]!,
                                    onChanged: (bool newValue) {
                                      setState(() {
                                        switchValues[option] = newValue;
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
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  VerticalSpace(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 15,right: 15),
                    child: TextWidget(
                      title: 'When enabled the KDS will print each ticket or label automatically.off toggle of,you will have to manually print each ticket or label.',
                      textAlign: TextAlign.start,
                      fontSize: 12,
                      textColor: ColorUtils.grey.withOpacity(0.86),
                      fontWeight: FontWeight.w300,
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
