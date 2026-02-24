import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
class Splitdesign extends StatefulWidget {
  const Splitdesign({super.key});

  @override
  State<Splitdesign> createState() => _SplitdesignState();
}

class _SplitdesignState extends State<Splitdesign> {

  Map<String, bool> switchValues = {
    "For Here": false,
    "Drive Thrus": false,
    "Curb Side": false,
    "TOGO": false,
    "Delivery": false,
    "Pickup": false,
  };

  Map<String, String?> selectedPositions = {
    "For Here": null,
    "Drive Thrus": null,
    "Curb Side": null,
    "TOGO": null,
    "Delivery": null,
    "Pickup": null,
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      children: switchValues.keys.map((option) {
        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextWidget(
                  title: option,
                  textAlign: TextAlign.center,
                  fontSize: 16,
                  textColor: ColorUtils.black.withOpacity(0.9),
                  fontWeight: FontWeight.w500,
                ),
                Spacer(),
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
                HorizontalSpace(width: 15),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedPositions[option] = "Top";
                        });
                      },
                      child: TextWidget(
                        title: 'Top',
                        textAlign: TextAlign.center,
                        fontSize: 16,
                        textColor: ColorUtils.black.withOpacity(0.7),
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    HorizontalSpace(width: 8),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedPositions[option] = "Top";
                        });
                      },
                      child: Container(
                        height: 25,
                        width: 25,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: selectedPositions[option] == "Top"
                              ? null
                              : Border.all(
                            color: ColorUtils.grey.withOpacity(0.3),
                            width: 1.4,
                          ),
                          image: selectedPositions[option] == "Top"
                              ? const DecorationImage(
                            image: AssetImage(
                                'assets/icons/check_Icon.png'),
                            fit: BoxFit.fill,
                          )
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
                HorizontalSpace(width: 10),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedPositions[option] = "Bottom";
                        });
                      },
                      child: TextWidget(
                        title: 'Bottom',
                        textAlign: TextAlign.center,
                        fontSize: 16,
                        textColor: ColorUtils.black.withOpacity(0.7),
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    HorizontalSpace(width: 8),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedPositions[option] = "Bottom";
                        });
                      },
                      child: Container(
                        height: 25,
                        width: 25,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: selectedPositions[option] == "Bottom"
                              ? null
                              : Border.all(
                            color: ColorUtils.grey.withOpacity(0.3),
                            width: 1.4,
                          ),
                          image: selectedPositions[option] == "Bottom"
                              ? const DecorationImage(
                            image: AssetImage(
                                'assets/icons/check_Icon.png'),
                            fit: BoxFit.fill,
                          )
                              : null,
                        ),
                      ),
                    ),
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
          ],
        );
      }).toList(),
    );
  }
}
