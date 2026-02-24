import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/screen_Size.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';

class OrderIsReadyForPickupSMS extends StatefulWidget {
  const OrderIsReadyForPickupSMS({super.key});

  @override
  State<OrderIsReadyForPickupSMS> createState() =>
      _OrderIsReadyForPickupSMSState();
}

class _OrderIsReadyForPickupSMSState extends State<OrderIsReadyForPickupSMS> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: screenHeight(context),
      width: screenWidth(context),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: ColorUtils.white,
                            border:
                                Border.all(color: ColorUtils.green, width: 2)),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: ColorUtils.green,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(8),
                                    bottomLeft: Radius.circular(8)),
                              ),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  TextWidget(
                                    title: 'FOR HERE',
                                    textAlign: TextAlign.center,
                                    fontSize: 14,
                                    textColor:
                                        ColorUtils.black.withOpacity(0.9),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  VerticalSpace(height: 10),
                                  TextWidget(
                                    title: 'READY',
                                    textAlign: TextAlign.center,
                                    fontSize: 14,
                                    textColor:
                                        ColorUtils.black.withOpacity(0.9),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: TextWidget(
                                title: 'Andy',
                                textAlign: TextAlign.center,
                                fontSize: 16,
                                textColor: ColorUtils.black.withOpacity(0.9),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                HorizontalSpace(width: 10),
                Expanded(
                  flex: 1,
                  child: Container(
                    color: ColorUtils.white,
                    padding: EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                          title: 'Order Summary:',
                          textAlign: TextAlign.start,
                          fontSize: 18,
                          textColor: ColorUtils.black.withOpacity(0.9),
                          fontWeight: FontWeight.w700,
                        ),
                        VerticalSpace(height: 10),
                        Row(
                          children: [
                            TextWidget(
                              title: 'Name : ',
                              textAlign: TextAlign.center,
                              fontSize: 14,
                              textColor: ColorUtils.black,
                              fontWeight: FontWeight.w500,
                            ),
                            TextWidget(
                              title: 'Sagar kr',
                              textAlign: TextAlign.center,
                              fontSize: 14,
                              textColor: ColorUtils.black.withOpacity(0.7),
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                        VerticalSpace(height: 10),
                        Row(
                          children: [
                            TextWidget(
                              title: 'Phone : ',
                              textAlign: TextAlign.center,
                              fontSize: 14,
                              textColor: ColorUtils.black,
                              fontWeight: FontWeight.w500,
                            ),
                            TextWidget(
                              title: '1234567890',
                              textAlign: TextAlign.center,
                              fontSize: 14,
                              textColor: ColorUtils.black.withOpacity(0.7),
                              fontWeight: FontWeight.w500,
                            ),
                            Spacer(),
                            Container(
                              padding: EdgeInsets.only(
                                  left: 10, right: 10, top: 8, bottom: 8),
                              decoration: BoxDecoration(
                                  color: ColorUtils.screenBackground,
                                  borderRadius: BorderRadius.circular(5)),
                              child: Center(
                                child: TextWidget(
                                  title: 'Resend SMS',
                                  textAlign: TextAlign.center,
                                  fontSize: 12,
                                  textColor: ColorUtils.white.withOpacity(0.9),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          ],
                        ),
                        VerticalSpace(height: 5),
                        Container(
                          padding: EdgeInsets.only(
                              left: 10, right: 10, top: 8, bottom: 8),
                          decoration: BoxDecoration(
                              color: ColorUtils.green,
                              borderRadius: BorderRadius.circular(5)),
                          child: Center(
                            child: TextWidget(
                              title: 'For here'.toUpperCase(),
                              textAlign: TextAlign.center,
                              fontSize: 14,
                              textColor: ColorUtils.black.withOpacity(0.9),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        VerticalSpace(height: 10),
                        SizedBox(
                          height: 150,
                          child: ListView.builder(
                            itemCount: 6,

                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 3),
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
                                        fontSize: 12,
                                        textColor: ColorUtils.white,
                                        fontWeight: FontWeight.bold ,
                                      ),
                                    ),
                                    HorizontalSpace(width: 5),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: (){
                                          setState(() {
                                          });
                                        },
                                        child: TextWidget(
                                          title:'Dark Roasted Coffee',
                                          textAlign: TextAlign.start,
                                          fontSize: 14,
                                          textColor: ColorUtils.black.withOpacity(0.9) ,
                                          fontWeight: FontWeight.bold ,
                                          // textDecoration: TextDecoration.lineThrough ,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        VerticalSpace(height: 10),
                        Container(
                          padding: EdgeInsets.only(
                              left: 10, right: 10, top: 8, bottom: 8),
                          decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(5)),
                          child: Center(
                            child: TextWidget(
                              title: 'complete & clear'.toUpperCase(),
                              textAlign: TextAlign.center,
                              fontSize: 14,
                              textColor: ColorUtils.white.withOpacity(0.9),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}