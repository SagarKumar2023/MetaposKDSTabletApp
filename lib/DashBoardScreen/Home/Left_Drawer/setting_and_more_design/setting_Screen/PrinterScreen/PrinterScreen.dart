import 'package:flutter/material.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/setting_and_more_design/setting_Screen/ScreenCommunicationScreen/Sandboxandroid.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';

import 'label_printer.dart';

class PrinterScreen extends StatefulWidget {
  const PrinterScreen({super.key});

  @override
  State<PrinterScreen> createState() => _PrinterScreenState();
}

class _PrinterScreenState extends State<PrinterScreen> {
  bool screenCommunicationSwitched = false;
  bool showLabelPrinter = false;

  @override
  Widget build(BuildContext context) {
    if (showLabelPrinter) {
      return LabelPrinter(
        onBack: () {
          setState(() {
            showLabelPrinter = false;
          });
        },
      );
    }

    return Container(
      color: Color(0xffd6dbdf),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding:
                  EdgeInsets.only(top: 18, bottom: 15, left: 10, right: 10),
              color: ColorUtils.white,
              child: Center(
                child: TextWidget(
                  title: 'Printer',
                  textAlign: TextAlign.start,
                  fontSize: 18,
                  textColor: ColorUtils.grey.withOpacity(0.86),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: TextWidget(
                      title: 'Scan',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  VerticalSpace(height: 5),
                  Container(
                    padding: EdgeInsets.only(
                        left: 15, top: 15, bottom: 15, right: 5),
                    decoration: BoxDecoration(
                      color: ColorUtils.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidget(
                          title: 'Printer',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.black,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          height: 20,
                          child: Switch(
                            trackOutlineColor: const WidgetStatePropertyAll(
                                Colors.transparent),
                            activeColor: Colors.white,
                            inactiveThumbColor: Colors.white,
                            inactiveTrackColor:
                                ColorUtils.green.withOpacity(0.5),
                            activeTrackColor: ColorUtils.green,
                            value: screenCommunicationSwitched,
                            onChanged: (bool newValue) {
                              setState(() {
                                screenCommunicationSwitched = newValue;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerticalSpace(height: 20),
                  TextWidget(
                    title: 'my printer'.toUpperCase(),
                    textAlign: TextAlign.start,
                    fontSize: 14,
                    textColor: ColorUtils.black.withOpacity(0.6),
                    fontWeight: FontWeight.w600,
                  ),
                  VerticalSpace(height: 5),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        showLabelPrinter = true;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.only(
                          left: 15, top: 15, bottom: 15, right: 5),
                      decoration: BoxDecoration(
                        color: ColorUtils.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextWidget(
                            title: '50J175643775438',
                            textAlign: TextAlign.start,
                            fontSize: 14,
                            textColor: ColorUtils.black,
                            fontWeight: FontWeight.w500,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              TextWidget(
                                title: 'Label Printer',
                                textAlign: TextAlign.start,
                                fontSize: 14,
                                textColor: ColorUtils.black.withOpacity(0.7),
                                fontWeight: FontWeight.w500,
                              ),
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
                  VerticalSpace(height: 20),
                  TextWidget(
                    title: 'Available printer'.toUpperCase(),
                    textAlign: TextAlign.start,
                    fontSize: 14,
                    textColor: ColorUtils.black.withOpacity(0.6),
                    fontWeight: FontWeight.w600,
                  ),
                  VerticalSpace(height: 5),
                  Container(
                    height: 200,
                    padding: const EdgeInsets.only(left: 10,right:10),
                    decoration: BoxDecoration(
                      color: ColorUtils.white,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: ListView.builder(
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10,bottom:10),
                              child: TextWidget(
                                title: 'Available printer'.toUpperCase(),
                                textAlign: TextAlign.start,
                                fontSize: 14,
                                textColor: ColorUtils.black.withOpacity(0.6),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Container(
                              height: 1.2,
                              color:ColorUtils.black.withOpacity(0.3),
                            )
                          ],
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
