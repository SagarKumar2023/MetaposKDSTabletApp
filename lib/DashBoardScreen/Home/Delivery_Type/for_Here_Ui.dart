import 'package:flutter/material.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:metaposkds/DashBoardScreen/Home/Right_Drawer/RightDrawerHoldScreen.dart';
import 'package:metaposkds/DashBoardScreen/Home/Right_Drawer/Right_Drawer.dart';
import 'package:metaposkds/provide/HoldAndReleaseItemProvider.dart';
import 'package:provider/provider.dart';

class ForHereUi extends StatefulWidget {
  const ForHereUi({super.key});

  @override
  State<ForHereUi> createState() => _ForHereUiState();
}

class _ForHereUiState extends State<ForHereUi> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10)
              ),
              color: ColorUtils.green,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(
                      title:'Andy',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor:ColorUtils.black,
                      fontWeight: FontWeight.bold ,
                    ),
                    Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ColorUtils.black
                      ),
                      child: Center(
                        child: TextWidget(
                          title:'X',
                          textAlign: TextAlign.start,
                          fontSize: 10,
                          textColor: ColorUtils.white.withOpacity(0.8),
                          fontWeight: FontWeight.w500 ,
                        ),
                      ),
                    ),
                  ],
                ),
                VerticalSpace(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(
                      title:'01:15:43 PM',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor:ColorUtils.black.withOpacity(0.8),
                      fontWeight: FontWeight.w500 ,
                    ),
                    TextWidget(
                      title:'00:01:00 PM',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.black.withOpacity(0.8),
                      fontWeight: FontWeight.w500 ,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          openRightDrawer(context,
                              onToFront: () {  },
                              onForward: () {  },
                              onBackward: () {  },
                              onToBack: () {  },
                              onHold: () => RightDrawerHoldScreen.showHoldDialog(context)
                          );
                        },
                        child: Container(
                          height: 40,
                          padding:EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                              color: ColorUtils.grey
                          ),
                          child: Center(
                            child: TextWidget(
                              title: '...',
                              textAlign: TextAlign.start,
                              fontSize: 20,
                              textColor: ColorUtils.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    HorizontalSpace(width: 2),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {

                        },
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.green,
                          ),
                          child: Center(
                            child: TextWidget(
                              title: 'for here'.toUpperCase(),
                              textAlign: TextAlign.start,
                              fontSize: 16,
                              textColor:ColorUtils.black ,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5,left: 1,right: 10,bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.only(left: 5,right: 5,top: 2,bottom: 2),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            color: ColorUtils.black.withOpacity(0.5)
                        ),
                        child: TextWidget(
                          title:'1',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.white,
                          fontWeight: FontWeight.bold ,
                        ),
                      ),
                      HorizontalSpace(width: 5),
                      Expanded(
                        child: TextWidget(
                          title:'Dark Roasted Coffee',
                          textAlign: TextAlign.start,
                          fontSize: 18,
                          textColor: ColorUtils.black.withOpacity(0.9),
                          fontWeight: FontWeight.bold ,
                        ),
                      ),
                    ],
                  ),
                ),
                // Padding(
                //   padding: const EdgeInsets.only(left: 25),
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       TextWidget(
                //         title:'Oat Milk',
                //         textAlign: TextAlign.start,
                //         fontSize: 14,
                //         textColor: Colors.blue,
                //         fontWeight: FontWeight.bold ,
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
