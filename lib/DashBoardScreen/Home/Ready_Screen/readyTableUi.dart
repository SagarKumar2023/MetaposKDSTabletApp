import 'package:flutter/material.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';

class ReadyTableUi extends StatefulWidget {
  const ReadyTableUi({super.key});

  @override
  State<ReadyTableUi> createState() => _ReadyTableUiState();
}

class _ReadyTableUiState extends State<ReadyTableUi> {
  bool isStartSelected = true;


  @override
  Widget build(BuildContext context) {

    return Container(
      width: 300,

      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          // border: Border.all(color: Colors.white)
          color: Colors.white
      ),
      child: Column(
        children: [
          Container(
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image(image: AssetImage('assets/icons/table_icon.png'),height: 30,),
                            TextWidget(
                              title:'Table 5',
                              textAlign: TextAlign.start,
                              fontSize: 14,
                              textColor: ColorUtils.white,
                              fontWeight: FontWeight.bold ,
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: TextWidget(
                            title:'Order #11613',
                            textAlign: TextAlign.start,
                            fontSize: 14,
                            textColor: ColorUtils.white.withOpacity(0.8),
                            fontWeight: FontWeight.w600 ,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height:40,
                      margin: EdgeInsets.only(top: 2,right: 8),
                      padding: EdgeInsets.only(left: 15,right: 15,top: 8,bottom: 8),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border:Border.all(color: ColorUtils.white.withOpacity(0.6))
                      ),
                      child: Center(
                        child: TextWidget(
                          title:'Done in',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.white,
                          fontWeight: FontWeight.w500 ,
                        ),
                      ),
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8,right: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        title:'1:44 PM',
                        textAlign: TextAlign.start,
                        fontSize: 14,
                        textColor:ColorUtils.white.withOpacity(0.8),
                        fontWeight: FontWeight.w500 ,
                      ),
                      TextWidget(
                        title:'5 mins',
                        textAlign: TextAlign.start,
                        fontSize: 14,
                        textColor: ColorUtils.white.withOpacity(0.8),
                        fontWeight: FontWeight.w500 ,
                      ),
                    ],
                  ),
                ),
                VerticalSpace(height: 10)
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      title:'2x',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.black,
                      fontWeight: FontWeight.bold ,
                    ),
                    HorizontalSpace(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                          title:'Cryspy Chicken Burger',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.black.withOpacity(0.8),
                          fontWeight: FontWeight.bold ,
                        ),
                        TextWidget(
                          title:'Regular',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.black.withOpacity(0.6),
                          fontWeight: FontWeight.bold ,
                        ),
                      ],
                    ),
                  ],
                ),
                VerticalSpace(height: 5),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      title:'1x',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.black,
                      fontWeight: FontWeight.bold ,
                    ),
                    HorizontalSpace(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                          title:'Cheese Veg Wrap ',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.black.withOpacity(0.8),
                          fontWeight: FontWeight.bold ,
                        ),
                        TextWidget(
                          title:'Regular',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.black.withOpacity(0.6),
                          fontWeight: FontWeight.bold ,
                        ),
                      ],
                    ),
                  ],
                ),

                VerticalSpace(height: 5),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      title:'1x',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.black,
                      fontWeight: FontWeight.bold ,
                    ),
                    HorizontalSpace(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                          title:'Coke',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.black.withOpacity(0.8),
                          fontWeight: FontWeight.bold ,
                        ),
                        TextWidget(
                          title:'Regular',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.black.withOpacity(0.6),
                          fontWeight: FontWeight.bold ,
                        ),
                      ],
                    ),
                  ],
                ),
                VerticalSpace(height: 10),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color(0xff36454F),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: TextWidget(
                        title: 'Print',
                        textAlign: TextAlign.start,
                        fontSize: 14,
                        textColor: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
