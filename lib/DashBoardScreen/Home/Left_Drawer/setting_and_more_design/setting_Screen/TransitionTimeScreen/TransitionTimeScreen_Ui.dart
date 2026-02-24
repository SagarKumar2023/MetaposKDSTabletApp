import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:flutter/material.dart';

class TransitionTimesScreenUi extends StatelessWidget {
  final String title;
  final String cautionTime;
  final String lateTime;
  const TransitionTimesScreenUi({super.key, required this.title, required this.cautionTime, required this.lateTime});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            title: title.toUpperCase(),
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
                        title: 'Caution Time',
                        textAlign: TextAlign.start,
                        fontSize: 14,
                        textColor: ColorUtils.black,
                        fontWeight: FontWeight.w500,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          TextWidget(
                            title: cautionTime,
                            textAlign: TextAlign.start,
                            fontSize: 14,
                            textColor: ColorUtils.grey.withOpacity(0.8),
                            fontWeight: FontWeight.w800,
                          ),
                          Icon(Icons.arrow_forward_ios,color: ColorUtils.grey.withOpacity(0.4),)
                        ],
                      )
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
                        title: 'Late Time',
                        textAlign: TextAlign.start,
                        fontSize: 14,
                        textColor: ColorUtils.black,
                        fontWeight: FontWeight.w500,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          TextWidget(
                            title: lateTime,
                            textAlign: TextAlign.start,
                            fontSize: 14,
                            textColor: ColorUtils.grey.withOpacity(0.8),
                            fontWeight: FontWeight.w800,
                          ),
                          Icon(Icons.arrow_forward_ios,color: ColorUtils.grey.withOpacity(0.4),)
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
    );
  }
}
