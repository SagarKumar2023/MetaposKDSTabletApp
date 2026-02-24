// import 'package:flutter/cupertino.dart';
// import 'package:metaposkds/constant/color_Utils.dart';
// import 'package:metaposkds/constant/spacer.dart';
// import 'package:metaposkds/widgets/my_Text.dart';
// import 'package:flutter/material.dart';
// class SoundScreen extends StatefulWidget {
//   const SoundScreen({super.key});
//
//   @override
//   State<SoundScreen> createState() => _SoundScreenState();
// }
// class _SoundScreenState extends State<SoundScreen> {
//   bool muteOrderSoundSwitched = false;
//   bool repeatUntilOrderSwitched = false;
//
//   double notificationVolume = 0.5;
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Color(0xffd6dbdf),
//       child: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               padding: EdgeInsets.only(
//                   top: 18,bottom: 15,left: 10,right: 10
//               ),
//               color: ColorUtils.white,
//               child: Center(
//                 child: TextWidget(
//                   title: 'Sounds',
//                   textAlign: TextAlign.start,
//                   fontSize: 18,
//                   textColor: ColorUtils.grey.withOpacity(0.86),
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(10),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   TextWidget(
//                     title: 'MASTER VOLUME'.toUpperCase(),
//                     textAlign: TextAlign.start,
//                     fontSize: 14,
//                     textColor: ColorUtils.black.withOpacity(0.7),
//                     fontWeight: FontWeight.w600,
//                   ),
//                   VerticalSpace(height: 5),
//                   Container(
//                     height: 55,
//                     // padding: EdgeInsets.only(left: 10,right: 10),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                       color: ColorUtils.white,
//                     ),
//                     child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(left: 11,right: 10),
//                           child: Slider(
//                             value: notificationVolume,
//                             min: 0,
//                             max: 1,
//                             divisions: 10,
//                             activeColor: Colors.blue,
//                             inactiveColor: Colors.grey,
//                             onChanged: (value) {
//                               setState(() {
//                                 notificationVolume = value;
//                               });
//                             },
//                           ),
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Icon(Icons.volume_mute, color: ColorUtils.black,size: 40,),
//                             Icon(Icons.volume_up, color: ColorUtils.black,size: 30,),
//                           ],
//                         )
//                       ],
//                     )
//                   ),
//                   VerticalSpace(height: 20),
//                   Container(
//                     padding: EdgeInsets.only(left: 15,top: 15,bottom: 15,right: 5),
//                     decoration: BoxDecoration(
//                       color: ColorUtils.white,
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         TextWidget(
//                           title: 'Mute Order Sounds',
//                           textAlign: TextAlign.start,
//                           fontSize: 14,
//                           textColor: ColorUtils.black,
//                           fontWeight: FontWeight.w500,
//                         ),
//                         /// by default switch on rahega
//                         /// agar on hai to ui ko hide kar dena hai
//                         /// agar off hai to ui display karna hai
//                         /// main bata ta hu ko sa ui ko hide displaye karna hai
//                         SizedBox(
//                           height: 20,
//                           child: Switch(
//                             trackOutlineColor:
//                             const WidgetStatePropertyAll(Colors.transparent),
//                             activeColor: Colors.white,
//                             inactiveThumbColor: Colors.white,
//                             inactiveTrackColor: Colors.blue.withOpacity(0.5),
//                             activeTrackColor: Colors.blue,
//                             value: muteOrderSoundSwitched,
//                             onChanged: (bool newValue) {
//                               setState(() {
//                                 muteOrderSoundSwitched = newValue;
//                               });
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   VerticalSpace(height: 20),
//                   Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                       color: ColorUtils.white,
//                     ),
//                     child: Column(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.all(12),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               TextWidget(
//                                 title: 'New Order',
//                                 textAlign: TextAlign.start,
//                                 fontSize: 14,
//                                 textColor: ColorUtils.black,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                               Row(
//                                 crossAxisAlignment: CrossAxisAlignment.end,
//                                 children: [
//                                   TextWidget(
//                                     title: 'Default',
//                                     textAlign: TextAlign.start,
//                                     fontSize: 14,
//                                     textColor: ColorUtils.black.withOpacity(0.5),
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                   Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.4),)
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//                         Container(
//                           height: 1,
//                           margin: EdgeInsets.only(left: 12,bottom: 5),
//                           color: ColorUtils.grey.withOpacity(0.4),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(12),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               TextWidget(
//                                 title: 'Repeat Until Order AcKnowledged',
//                                 textAlign: TextAlign.start,
//                                 fontSize: 14,
//                                 textColor: ColorUtils.black,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                               SizedBox(
//                                 height: 20,
//                                 child: Switch(
//                                   trackOutlineColor:
//                                   const WidgetStatePropertyAll(Colors.transparent),
//                                   activeColor: Colors.white,
//                                   inactiveThumbColor: Colors.white,
//                                   inactiveTrackColor: Colors.blue.withOpacity(0.5),
//                                   activeTrackColor: Colors.blue,
//                                   value: repeatUntilOrderSwitched,
//                                   onChanged: (bool newValue) {
//                                     setState(() {
//                                       repeatUntilOrderSwitched = newValue;
//                                     });
//                                   },
//                                 ),
//                               ),
//
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   VerticalSpace(height: 5),
//                   TextWidget(
//                     title: 'For takeout screen. Repeat the sound until the order is marked \"in Progress\"',
//                     textAlign: TextAlign.start,
//                     fontSize: 13,
//                     textColor: ColorUtils.black,
//                     fontWeight: FontWeight.w300,
//                   ),
//                   VerticalSpace(height: 20),
//                   Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                       color: ColorUtils.white,
//                     ),
//                     child: Column(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.all(12),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               TextWidget(
//                                 title: 'Curbside \"I\'m Here!\"',
//                                 textAlign: TextAlign.start,
//                                 fontSize: 14,
//                                 textColor: ColorUtils.black,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                               Row(
//                                 crossAxisAlignment: CrossAxisAlignment.end,
//                                 children: [
//                                   TextWidget(
//                                     title: 'Default',
//                                     textAlign: TextAlign.start,
//                                     fontSize: 14,
//                                     textColor: ColorUtils.black.withOpacity(0.5),
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                   Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.4),)
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//                         Container(
//                           height: 1,
//                           margin: EdgeInsets.only(left: 12,bottom: 5),
//                           color: ColorUtils.grey.withOpacity(0.4),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(12),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               TextWidget(
//                                 title: 'Repeat Until Order AcKnowledged',
//                                 textAlign: TextAlign.start,
//                                 fontSize: 14,
//                                 textColor: ColorUtils.black,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                               SizedBox(
//                                 height: 20,
//                                 child: Switch(
//                                   trackOutlineColor:
//                                   const WidgetStatePropertyAll(Colors.transparent),
//                                   activeColor: Colors.white,
//                                   inactiveThumbColor: Colors.white,
//                                   inactiveTrackColor: Colors.blue.withOpacity(0.5),
//                                   activeTrackColor: Colors.blue,
//                                   value: repeatUntilOrderSwitched,
//                                   onChanged: (bool newValue) {
//                                     setState(() {
//                                       repeatUntilOrderSwitched = newValue;
//                                     });
//                                   },
//                                 ),
//                               ),
//
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   VerticalSpace(height: 5),
//                   TextWidget(
//                     title: 'For takeout screen. Repeat the sound until the order is marked \"Completed\" or silenced',
//                     textAlign: TextAlign.start,
//                     fontSize: 13,
//                     textColor: ColorUtils.black,
//                     fontWeight: FontWeight.w300,
//                   ),
//
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:flutter/material.dart';

class SoundScreen extends StatefulWidget {
  const SoundScreen({super.key});

  @override
  State<SoundScreen> createState() => _SoundScreenState();
}

class _SoundScreenState extends State<SoundScreen> {
  bool muteOrderSoundSwitched = false;
  bool repeatUntilOrderSwitched = false;
  double notificationVolume = 0.5;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffd6dbdf),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              color: ColorUtils.white,
              child: Center(
                child: TextWidget(
                  title: 'Sounds',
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
                  TextWidget(
                    title: 'MASTER VOLUME'.toUpperCase(),
                    textAlign: TextAlign.start,
                    fontSize: 14,
                    textColor: ColorUtils.black.withOpacity(0.7),
                    fontWeight: FontWeight.w600,
                  ),
                  VerticalSpace(height: 5),
                  Container(
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: ColorUtils.white,
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Slider(
                            value: notificationVolume,
                            min: 0,
                            max: 1,
                            divisions: 10,
                            activeColor: Colors.blue,
                            inactiveColor: Colors.grey,
                            onChanged: (value) {
                              setState(() {
                                notificationVolume = value;
                              });
                            },
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.volume_mute, color: ColorUtils.black, size: 40),
                            Icon(Icons.volume_up, color: ColorUtils.black, size: 30),
                          ],
                        )
                      ],
                    ),
                  ),
                  VerticalSpace(height: 20),
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: ColorUtils.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidget(
                          title: 'Mute Order Sounds',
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
                            value: muteOrderSoundSwitched,
                            onChanged: (bool newValue) {
                              setState(() {
                                muteOrderSoundSwitched = newValue;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!muteOrderSoundSwitched) ...[
                    VerticalSpace(height: 20),
                    _buildOrderSoundOptions(),
                    VerticalSpace(height: 20),
                    _buildCurbsideSoundOptions(),
                  ]
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSoundOptions() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: ColorUtils.white,
      ),
      child: Column(
        children: [
          _buildSoundOption('New Order', 'Default'),
          _buildDivider(),
          _buildToggleOption('Repeat Until Order AcKnowledged'),
        ],
      ),
    );
  }

  Widget _buildCurbsideSoundOptions() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: ColorUtils.white,
      ),
      child: Column(
        children: [
          _buildSoundOption('Curbside \"I\'m Here!\"', 'Default'),
              _buildDivider(),
          _buildToggleOption('Repeat Until Order AcKnowledged'),
        ],
      ),
    );
  }

  Widget _buildSoundOption(String title, String value) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget(
            title: title,
            textAlign: TextAlign.start,
            fontSize: 14,
            textColor: ColorUtils.black,
            fontWeight: FontWeight.w500,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextWidget(
                title: value,
                textAlign: TextAlign.start,
                fontSize: 14,
                textColor: ColorUtils.black.withOpacity(0.5),
                fontWeight: FontWeight.bold,
              ),
              Icon(Icons.arrow_forward_ios, color: ColorUtils.black.withOpacity(0.4)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToggleOption(String title) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget(
            title: title,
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
              value: repeatUntilOrderSwitched,
              onChanged: (bool newValue) {
                setState(() {
                  repeatUntilOrderSwitched = newValue;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() => Container(height: 1, margin: EdgeInsets.symmetric(horizontal: 12), color: ColorUtils.grey.withOpacity(0.4));
}
