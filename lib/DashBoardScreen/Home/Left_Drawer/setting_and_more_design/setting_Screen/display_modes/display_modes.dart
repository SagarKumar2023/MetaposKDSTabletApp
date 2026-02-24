
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:flutter/material.dart';

import 'display_Ui_One.dart';

class DisplayModes extends StatefulWidget {
  const DisplayModes({super.key});

  @override
  State<DisplayModes> createState() => _DisplayModesState();
}

class _DisplayModesState extends State<DisplayModes> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffd6dbdf),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.only(
                  top: 18,bottom: 15,left: 10,right: 10
              ),
              color: ColorUtils.white,
              child: Center(
                child: TextWidget(
                  title: 'Display Modes',
                  textAlign: TextAlign.start,
                  fontSize: 18,
                  textColor: ColorUtils.grey.withOpacity(0.86),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            DisplayUiOne()

            // Container(
            //   margin: EdgeInsets.only(left: 5,right: 5),
            //   decoration: BoxDecoration(
            //       color: ColorUtils.white
            //   ),
            //   child: Column(
            //     children: [
            //       Padding(
            //         padding: EdgeInsets.all(8),
            //         child: Row(
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           children: [
            //             Expanded(
            //               child: Container(
            //                 padding: EdgeInsets.only(left: 4,right: 4,top: 10,bottom: 10),
            //                 decoration: BoxDecoration(
            //                     borderRadius: BorderRadius.circular(10),
            //                     color: ColorUtils.white,
            //                     border: Border.all(color: ColorUtils.black.withOpacity(0.3),width: 1.2)
            //                 ),
            //                 child: Column(
            //                   mainAxisAlignment: MainAxisAlignment.center,
            //                   crossAxisAlignment: CrossAxisAlignment.center,
            //                   children: [
            //                     Container(
            //                       height: 100,
            //                       decoration: BoxDecoration(
            //                         border: Border.all(color: ColorUtils.black.withOpacity(0.2)),
            //                         borderRadius: BorderRadius.circular(10),
            //                           image: DecorationImage(image: AssetImage('assets/room_layout/room_layout1.png'),fit: BoxFit.fill)
            //                       ),
            //                     ),
            //                     VerticalSpace(height: 8),
            //                     TextWidget(
            //                       title:'Tiled',
            //                       textAlign: TextAlign.center,
            //                       fontSize: 18,
            //                       textColor: ColorUtils.black.withOpacity(0.7),
            //                       fontWeight: FontWeight.bold ,
            //                     ),
            //                     VerticalSpace(height: 3),
            //                     TextWidget(
            //                       title:'Top to bottom, left to right. tickets fill in where they fit.',
            //                       textAlign: TextAlign.center,
            //                       fontSize: 14,
            //                       textColor:  ColorUtils.black.withOpacity(0.8),
            //                       fontWeight: FontWeight.w600 ,
            //                     ),
            //                     VerticalSpace(height: 3),
            //                     TextWidget(
            //                       title:'Most tickets on screen.',
            //                       textAlign: TextAlign.center,
            //                       fontSize: 14,
            //                       textColor:  ColorUtils.black.withOpacity(0.9),
            //                       fontWeight: FontWeight.w700 ,
            //                     ),
            //                     VerticalSpace(height: 8),
            //                     Container(
            //                       height: 25,
            //                       width: 25,
            //                       decoration: BoxDecoration(
            //                           shape: BoxShape.circle,
            //                           // border: Border.all(color: ColorUtils.black),
            //                           image: DecorationImage(image: AssetImage('assets/icons/check_Icon.png'),fit: BoxFit.fill)
            //                       ),
            //                     )
            //                   ],
            //                 ),
            //               ),
            //             ),
            //             HorizontalSpace(width: 5),
            //             Expanded(
            //               child: Container(
            //                 padding: EdgeInsets.only(left: 4,right: 4,top: 10,bottom: 10),
            //                 decoration: BoxDecoration(
            //                     borderRadius: BorderRadius.circular(10),
            //                     color: ColorUtils.white,
            //                     border: Border.all(color: ColorUtils.black.withOpacity(0.3),width: 1.2)
            //                 ),
            //                 child: Column(
            //                   mainAxisAlignment: MainAxisAlignment.center,
            //                   crossAxisAlignment: CrossAxisAlignment.center,
            //                   children: [
            //                     Container(
            //                       height: 100,
            //                       decoration: BoxDecoration(
            //                           border: Border.all(color: ColorUtils.black.withOpacity(0.2)),
            //                           borderRadius: BorderRadius.circular(10),
            //                           image: DecorationImage(image: AssetImage('assets/room_layout/room_layout2.png'),fit: BoxFit.fill)
            //                       ),
            //                     ),
            //                     VerticalSpace(height: 8),
            //                     TextWidget(
            //                       title:'Classic',
            //                       textAlign: TextAlign.center,
            //                       fontSize: 18,
            //                       textColor: ColorUtils.black.withOpacity(0.7),
            //                       fontWeight: FontWeight.bold ,
            //                     ),
            //                     VerticalSpace(height: 3),
            //                     TextWidget(
            //                       title:' left to right. One horizontal row of tickets.',
            //                       textAlign: TextAlign.center,
            //                       fontSize: 14,
            //                       textColor:  ColorUtils.black.withOpacity(0.8),
            //                       fontWeight: FontWeight.w600 ,
            //                     ),
            //                     VerticalSpace(height: 3),
            //                     TextWidget(
            //                       title:'Simple,clean.',
            //                       textAlign: TextAlign.center,
            //                       fontSize: 14,
            //                       textColor:  ColorUtils.black.withOpacity(0.9),
            //                       fontWeight: FontWeight.w700 ,
            //                     ),
            //                     VerticalSpace(height: 8),
            //                     Container(
            //                       height: 25,
            //                       width: 25,
            //                       decoration: BoxDecoration(
            //                           shape: BoxShape.circle,
            //                           // border: Border.all(color: ColorUtils.black),
            //                           image: DecorationImage(image: AssetImage('assets/icons/check_Icon.png'),fit: BoxFit.fill)
            //                       ),
            //                     )
            //                   ],
            //                 ),
            //               ),
            //             ),
            //             HorizontalSpace(width: 5),
            //             Expanded(
            //               child: Container(
            //                 padding: EdgeInsets.only(left: 4,right: 4,top: 10,bottom: 10),
            //                 decoration: BoxDecoration(
            //                     borderRadius: BorderRadius.circular(10),
            //                     color: ColorUtils.white,
            //                     border: Border.all(color: ColorUtils.black.withOpacity(0.3),width: 1.2)
            //                 ),
            //                 child: Column(
            //                   mainAxisAlignment: MainAxisAlignment.center,
            //                   crossAxisAlignment: CrossAxisAlignment.center,
            //                   children: [
            //                     Container(
            //                       height: 100,
            //                       decoration: BoxDecoration(
            //                           border: Border.all(color: ColorUtils.black.withOpacity(0.2)),
            //                           borderRadius: BorderRadius.circular(10),
            //                           image: DecorationImage(image: AssetImage('assets/room_layout/room_layout1.png'),fit: BoxFit.fill)
            //                       ),
            //                     ),
            //                     VerticalSpace(height: 8),
            //                     TextWidget(
            //                       title:'Split',
            //                       textAlign: TextAlign.center,
            //                       fontSize: 18,
            //                       textColor: ColorUtils.black.withOpacity(0.7),
            //                       fontWeight: FontWeight.bold ,
            //                     ),
            //                     VerticalSpace(height: 3),
            //                     TextWidget(
            //                       title:'left to right two separate horizontal rows of tickets.',
            //                       textAlign: TextAlign.center,
            //                       fontSize: 14,
            //                       textColor:  ColorUtils.black.withOpacity(0.8),
            //                       fontWeight: FontWeight.w600 ,
            //                     ),
            //                     VerticalSpace(height: 3),
            //                     TextWidget(
            //                       title:'Orgnized by order type.',
            //                       textAlign: TextAlign.center,
            //                       fontSize: 14,
            //                       textColor:  ColorUtils.black.withOpacity(0.9),
            //                       fontWeight: FontWeight.w700 ,
            //                     ),
            //                     VerticalSpace(height: 8),
            //                     Container(
            //                       height: 25,
            //                       width: 25,
            //                       decoration: BoxDecoration(
            //                           shape: BoxShape.circle,
            //                           // border: Border.all(color: ColorUtils.black),
            //                           image: DecorationImage(image: AssetImage('assets/icons/check_Icon.png'),fit: BoxFit.fill)
            //                       ),
            //                     )
            //                   ],
            //                 ),
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //       Container(
            //         height: 1,
            //         color: ColorUtils.grey.withOpacity(0.2),
            //       ),
            //       /// is container me dikhana hai
            //       /// agar tiled select hai to tiledDesign()
            //       /// agar classic select hai to classicDesign()
            //       ///agar split select hai to splitDesign(),
            //       Container(
            //         height: 200,
            //         child: Column(
            //           children: [
            //
            //           ],
            //         ),
            //       )
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
