import 'package:flutter/material.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:provider/provider.dart';
import '../../../provide/HoldAndReleaseItemProvider.dart';


class LeftHoldsScreen extends StatefulWidget {
  const LeftHoldsScreen({super.key});

  @override
  State<LeftHoldsScreen> createState() => _LeftHoldsScreenState();
}

class _LeftHoldsScreenState extends State<LeftHoldsScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Color(0xffd6dbdf),
          borderRadius: BorderRadius.circular(10)
      ),
      margin: EdgeInsets.all(25),
      width: double.infinity,
      height: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(10),
                    topLeft: Radius.circular(10),
                  ),
                  color: ColorUtils.white
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: TextWidget(
                      title:'Close',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: Colors.blue,
                      fontWeight: FontWeight.w500 ,
                    ),
                  ),
                  TextWidget(
                    title:'Order On Holds',
                    textAlign: TextAlign.start,
                    fontSize: 14,
                    textColor: ColorUtils.black,
                    fontWeight: FontWeight.bold ,
                  ),
                  Container()
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Consumer<HoldAndReleaseItemProvider>(builder: (context, provider, child) {
                    return   Container(
                      height: 55,
                      width: 160,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: ElevatedButton(
                          onPressed: () {
                            provider.restoreWidget();
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                              surfaceTintColor:ColorUtils.white,
                              elevation: 0,
                              backgroundColor:ColorUtils.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              )),
                          child: Center(
                            child: TextWidget(
                              title:'Release',
                              textAlign: TextAlign.start,
                              fontSize: 16,
                              textColor: Colors.blue,
                              fontWeight: FontWeight.bold ,
                            ),
                          )
                      ),
                    );
                  },),
                  HorizontalSpace(width: 15),
                  Expanded(
                    child: Container(
                      height: 55,
                      padding: EdgeInsets.only(left: 15,right: 15,bottom: 5,top: 5),
                      decoration: BoxDecoration(
                        color: ColorUtils.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextWidget(
                            title:'Andy|PICKUP',
                            textAlign: TextAlign.start,
                            fontSize: 14,
                            textColor: ColorUtils.black,
                            fontWeight: FontWeight.w500 ,
                          ),
                          TextWidget(
                            title:'On hold until 1:22PM',
                            textAlign: TextAlign.start,
                            fontSize: 14,
                            textColor: ColorUtils.black.withOpacity(0.5),
                            fontWeight: FontWeight.bold ,
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}