import 'package:flutter/material.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'Sandboxandroid.dart';

class ScreenCommunicationScreen extends StatefulWidget {
  const ScreenCommunicationScreen({super.key});

  @override
  State<ScreenCommunicationScreen> createState() => _ScreenCommunicationScreenState();
}

class _ScreenCommunicationScreenState extends State<ScreenCommunicationScreen> {
  bool screenCommunicationSwitched = false;
  bool showSandboxAndroid = false;

  @override
  Widget build(BuildContext context) {
    if (showSandboxAndroid) {
      return SandboxAndroid(
        onBack: () {
          setState(() {
            showSandboxAndroid = false;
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
              padding: EdgeInsets.only(top: 18, bottom: 15, left: 10, right: 10),
              color: ColorUtils.white,
              child: Center(
                child: TextWidget(
                  title: 'Screen Communication',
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
                  VerticalSpace(height: 5),
                  Container(
                    padding: EdgeInsets.only(left: 15, top: 15, bottom: 15, right: 5),
                    decoration: BoxDecoration(
                      color: ColorUtils.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidget(
                          title: 'Screen Communication',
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
                  if (screenCommunicationSwitched) ...[
                    VerticalSpace(height: 20),
                    TextWidget(
                      title: 'my screen communications'.toUpperCase(),
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.black.withOpacity(0.7),
                      fontWeight: FontWeight.w600,
                    ),
                    VerticalSpace(height: 5),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          showSandboxAndroid = true;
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
                              title: 'Sandboxandroid',
                              textAlign: TextAlign.start,
                              fontSize: 14,
                              textColor: ColorUtils.black,
                              fontWeight: FontWeight.w500,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                TextWidget(
                                  title: 'Sent to Next',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black.withOpacity(0.7),
                                  fontWeight: FontWeight.bold,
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
                      title: 'available screens on network'.toUpperCase(),
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.black.withOpacity(0.7),
                      fontWeight: FontWeight.w600,
                    ),
                    VerticalSpace(height: 5),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(left: 15, top: 15, bottom: 15, right: 5),
                      decoration: BoxDecoration(
                        color: ColorUtils.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextWidget(
                        title: 'content space',
                        textAlign: TextAlign.start,
                        fontSize: 14,
                        textColor: ColorUtils.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ]
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
