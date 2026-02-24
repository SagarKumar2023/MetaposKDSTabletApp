import 'package:flutter/material.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/screen_Size.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
class RightDrawerButton extends StatelessWidget {
  final String title;
  final String icon;
  final VoidCallback onTap;
  final double? titleSize;
  const RightDrawerButton({super.key, required this.title, required this.icon, required this.onTap, this.titleSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(45),
      ),
      child: ElevatedButton(
        onPressed: () {
          onTap();
        },
        style: ElevatedButton.styleFrom(
            surfaceTintColor:ColorUtils.grey.withOpacity(0.3),
            elevation: 0,
            backgroundColor:ColorUtils.grey.withOpacity(0.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            )),
        child:  Padding(
          padding: EdgeInsets.only(left: 2,right: 2,bottom: 8,top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image(image: AssetImage(icon),height: 20,),
              // Icon(Icons.cloud_outlined,color: ColorUtils.black.withOpacity(0.6),),
              TextWidget(
                title:'$title'.toUpperCase(),
                textAlign: TextAlign.center,
                fontSize: titleSize??13,
                textColor: ColorUtils.black,
                fontWeight: FontWeight.w600 ,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
