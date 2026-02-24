import 'package:flutter/material.dart';
import 'package:metaposkds/DashBoardScreen/Home/Right_Drawer/RightDrawerHoldScreen.dart';
import 'package:metaposkds/DashBoardScreen/Home/Right_Drawer/Right_Drawer.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/provide/HoldAndReleaseItemProvider.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:provider/provider.dart';

class PickupUi extends StatefulWidget {
  const PickupUi({super.key});

  @override
  State<PickupUi> createState() => _PickupUiState();
}

class _PickupUiState extends State<PickupUi> {
  bool titleStrike = false;
  bool subTitleStrike = false;
  bool subTitleStrikeTwo = false;
  double rightDrawerWidth = 180;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), color: Colors.white),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10), topRight: Radius.circular(10)),
              color: ColorUtils.green,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(
                      title: 'Andy',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle, color: ColorUtils.black),
                      child: Center(
                        child: TextWidget(
                          title: 'X',
                          textAlign: TextAlign.start,
                          fontSize: 10,
                          textColor: ColorUtils.white.withOpacity(0.8),
                          fontWeight: FontWeight.w500,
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
                      title: '01:15:43 PM',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.black.withOpacity(0.8),
                      fontWeight: FontWeight.w500,
                    ),
                    TextWidget(
                      title: '00:01:00 PM',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.black.withOpacity(0.8),
                      fontWeight: FontWeight.w500,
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
                    GestureDetector(
                      onTap: () {
                        openRightDrawer(context,
                            onToFront: () {},
                            onForward: () {},
                            onBackward: () {},
                            onToBack: () {},
                            onHold: () =>
                                RightDrawerHoldScreen.showHoldDialog(context));
                      },
                      child: Container(
                        height: 40,
                        width: 95,
                        padding: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(color: ColorUtils.grey),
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
                    HorizontalSpace(width: 2),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {},
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.cyan,
                          ),
                          child: Center(
                            child: TextWidget(
                              title: 'PICKUP at 1:55 PM',
                              textAlign: TextAlign.start,
                              fontSize: 14,
                              textColor: ColorUtils.black.withOpacity(0.9),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  height: 200,
                  child: Expanded(
                      child: ListView.builder(
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 5,left: 1,right: 10),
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
                                      child: GestureDetector(
                                        onTap: (){
                                          setState(() {
                                            titleStrike = !titleStrike;
                                          });
                                        },
                                        child: TextWidget(
                                          title:'Dark Roasted Coffee',
                                          textAlign: TextAlign.start,
                                          fontSize: 18,
                                          textColor:titleStrike ? ColorUtils.black.withOpacity(0.7) : ColorUtils.black.withOpacity(0.9),
                                          fontWeight: FontWeight.bold ,
                                          textDecoration: titleStrike ? TextDecoration.lineThrough : TextDecoration.none,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 20,bottom: 10,right: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: (){
                                        setState(() {
                                          subTitleStrike = !subTitleStrike;
                                        });
                                      },
                                      child: TextWidget(
                                        title:'Cream',
                                        textAlign: TextAlign.start,
                                        fontSize: 14,
                                        textColor:subTitleStrike ? ColorUtils.black.withOpacity(0.7) : Colors.blue,
                                        textDecoration: subTitleStrike ? TextDecoration.lineThrough : TextDecoration.none,
                                        fontWeight: FontWeight.bold ,
                                        textDecorationStyle: TextDecorationStyle.wavy,
                                      ),
                                    ),
                                    VerticalSpace(height: 2),
                                    GestureDetector(
                                      onTap: (){
                                        setState(() {
                                          subTitleStrikeTwo = !subTitleStrikeTwo;
                                        });
                                      },
                                      child: TextWidget(
                                        title:'2 Sugar',
                                        textAlign: TextAlign.start,
                                        fontSize: 14,
                                        textColor:subTitleStrikeTwo ? ColorUtils.black.withOpacity(0.7) : Colors.blue,
                                        textDecoration: subTitleStrikeTwo ? TextDecoration.lineThrough : TextDecoration.none,
                                        fontWeight: FontWeight.bold ,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ) ;
                        },
                      )),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
