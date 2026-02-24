// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:metaposkds/constant/color_Utils.dart';
// import 'package:metaposkds/constant/spacer.dart';
// import 'package:metaposkds/widgets/my_Text.dart';
//
// class ClassicDesign extends StatefulWidget {
//   const ClassicDesign({super.key});
//
//   @override
//   State<ClassicDesign> createState() => _ClassicDesignState();
// }
//
// class _ClassicDesignState extends State<ClassicDesign> {
//   bool isSwitchOn = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         /// switch multi selected bana na hai
//         /// user jis bhi switch ko on karega uska value ko store kar lega
//         /// chache jo bhi ho
//         /// for Here, drive thrus,curb side ,togo,delivery
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             TextWidget(
//               title: 'For Here',
//               textAlign: TextAlign.center,
//               fontSize: 16,
//               textColor: ColorUtils.black.withOpacity(0.7),
//               fontWeight: FontWeight.bold,
//             ),
//             SizedBox(
//               height: 20,
//               child: Switch(
//                 trackOutlineColor:WidgetStatePropertyAll(Colors.transparent),
//                 activeColor: Colors.white,
//                 inactiveThumbColor: Colors.white,
//                 inactiveTrackColor: Colors.blue.withOpacity(0.5),
//                 activeTrackColor: Colors.blue,
//                 value: isSwitchOn,
//                 onChanged: (bool newValue) {
//                   setState(() {
//                     isSwitchOn = newValue;
//                   });
//                 },
//               ),
//             ),
//           ],
//         ),
//         Container(
//           margin: EdgeInsets.only(top: 15),
//           height: 1,
//           color: ColorUtils.grey.withOpacity(0.2),
//         ),
//         VerticalSpace(height: 15),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             TextWidget(
//               title: 'Drive Thrus',
//               textAlign: TextAlign.center,
//               fontSize: 16,
//               textColor: ColorUtils.black.withOpacity(0.7),
//               fontWeight: FontWeight.bold,
//             ),
//             SizedBox(
//               height: 20,
//               child: Switch(
//                 trackOutlineColor:WidgetStatePropertyAll(Colors.transparent),
//                 activeColor: Colors.white,
//                 inactiveThumbColor: Colors.white,
//                 inactiveTrackColor: Colors.blue.withOpacity(0.5),
//                 activeTrackColor: Colors.blue,
//                 value: isSwitchOn,
//                 onChanged: (bool newValue) {
//                   setState(() {
//                     isSwitchOn = newValue;
//                   });
//                 },
//               ),
//             ),
//           ],
//         ),
//         Container(
//           margin: EdgeInsets.only(top: 15),
//           height: 1,
//           color: ColorUtils.grey.withOpacity(0.2),
//         ),
//         VerticalSpace(height: 15),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             TextWidget(
//               title: 'Curb Side',
//               textAlign: TextAlign.center,
//               fontSize: 16,
//               textColor: ColorUtils.black.withOpacity(0.7),
//               fontWeight: FontWeight.bold,
//             ),
//             SizedBox(
//               height: 20,
//               child: Switch(
//                 trackOutlineColor:WidgetStatePropertyAll(Colors.transparent),
//                 activeColor: Colors.white,
//                 inactiveThumbColor: Colors.white,
//                 inactiveTrackColor: Colors.blue.withOpacity(0.5),
//                 activeTrackColor: Colors.blue,
//                 value: isSwitchOn,
//                 onChanged: (bool newValue) {
//                   setState(() {
//                     isSwitchOn = newValue;
//                   });
//                 },
//               ),
//             ),
//           ],
//         ),
//         Container(
//           margin: EdgeInsets.only(top: 15),
//           height: 1,
//           color: ColorUtils.grey.withOpacity(0.2),
//         ),
//         VerticalSpace(height: 15),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             TextWidget(
//               title: 'TOGO',
//               textAlign: TextAlign.center,
//               fontSize: 16,
//               textColor: ColorUtils.black.withOpacity(0.7),
//               fontWeight: FontWeight.bold,
//             ),
//             SizedBox(
//               height: 20,
//               child: Switch(
//                 trackOutlineColor:WidgetStatePropertyAll(Colors.transparent),
//                 activeColor: Colors.white,
//                 inactiveThumbColor: Colors.white,
//                 inactiveTrackColor: Colors.blue.withOpacity(0.5),
//                 activeTrackColor: Colors.blue,
//                 value: isSwitchOn,
//                 onChanged: (bool newValue) {
//                   setState(() {
//                     isSwitchOn = newValue;
//                   });
//                 },
//               ),
//             ),
//           ],
//         ),
//         Container(
//           margin: EdgeInsets.only(top: 15),
//           height: 1,
//           color: ColorUtils.grey.withOpacity(0.2),
//         ),
//         VerticalSpace(height: 15),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             TextWidget(
//               title: 'Delivery',
//               textAlign: TextAlign.center,
//               fontSize: 16,
//               textColor: ColorUtils.black.withOpacity(0.7),
//               fontWeight: FontWeight.bold,
//             ),
//             SizedBox(
//               height: 20,
//               child: Switch(
//                 trackOutlineColor:WidgetStatePropertyAll(Colors.transparent),
//                 activeColor: Colors.white,
//                 inactiveThumbColor: Colors.white,
//                 inactiveTrackColor: Colors.blue.withOpacity(0.5),
//                 activeTrackColor: Colors.blue,
//                 value: isSwitchOn,
//                 onChanged: (bool newValue) {
//                   setState(() {
//                     isSwitchOn = newValue;
//                   });
//                 },
//               ),
//             ),
//           ],
//         ),
//         Container(
//           margin: EdgeInsets.only(top: 15),
//           height: 1,
//           color: ColorUtils.grey.withOpacity(0.2),
//         ),
//
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';

class ClassicDesign extends StatefulWidget {
  const ClassicDesign({super.key});

  @override
  State<ClassicDesign> createState() => _ClassicDesignState();
}

class _ClassicDesignState extends State<ClassicDesign> {

  Map<String, bool> switchValues = {
    "For Here": false,
    "Drive Thrus": false,
    "Curb Side": false,
    "TOGO": false,
    "Delivery": false,
    "Pickup": false,
  };

  @override
  Widget build(BuildContext context) {
    return Column(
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
    );
  }
}
