import 'package:flutter/cupertino.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:flutter/material.dart';
import 'TransitionTimeScreen_Ui.dart';
class TransitionTimeScreen extends StatefulWidget {
  const TransitionTimeScreen({super.key});

  @override
  State<TransitionTimeScreen> createState() => _TransitionTimeScreenState();
}

class _TransitionTimeScreenState extends State<TransitionTimeScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffd6dbdf),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(
                  top: 18,bottom: 15,left: 10,right: 10
              ),
              color: ColorUtils.white,
              child: Center(
                child: TextWidget(
                  title: 'Transition Times',
                  textAlign: TextAlign.start,
                  fontSize: 18,
                  textColor: ColorUtils.grey.withOpacity(0.86),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            TransitionTimesScreenUi(
              title: 'for here',
              cautionTime: '5:00 min',
              lateTime: '8:00 min',
            ),
            TransitionTimesScreenUi(
              title: 'Drive thru',
              cautionTime: '5:00 min',
              lateTime: '8:00 min',
            ),
            TransitionTimesScreenUi(
              title: 'curb side',
              cautionTime: '5:00 min',
              lateTime: '8:00 min',
            ),
            TransitionTimesScreenUi(
              title: 'togo',
              cautionTime: '5:00 min',
              lateTime: '8:00 min',
            ),
            TransitionTimesScreenUi(
              title: 'delivery',
              cautionTime: '5:00 min',
              lateTime: '8:00 min',
            ),
            TransitionTimesScreenUi(
              title: 'pickup',
              cautionTime: '5:00 min',
              lateTime: '8:00 min',
            )



          ],
        ),
      ),
    );
  }
}
