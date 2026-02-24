import 'package:flutter/material.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:metaposkds/constant/color_Utils.dart';

class SandboxAndroid extends StatefulWidget {
  final VoidCallback onBack;

  const SandboxAndroid({super.key, required this.onBack});

  @override
  State<SandboxAndroid> createState() => _SandboxAndroidState();
}

class _SandboxAndroidState extends State<SandboxAndroid> {
  bool orderReadySwitched = false;
  bool forHereSwitched = false;
  bool forHereIncludeSwitched = false;
  bool driveThroughSwitched = false;
  bool driveThroughIncludeSwitched = false;
  String selectedOption = "";

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffd6dbdf),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(top: 18, bottom: 15, left: 10, right: 10),
              color: ColorUtils.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: widget.onBack,
                    child: Image(
                      image: AssetImage("assets/icons/arrow_back.png"),
                      height: 30,
                    ),
                  ),
                  TextWidget(
                    title: 'Sandboxandroid',
                    textAlign: TextAlign.start,
                    fontSize: 16,
                    textColor: ColorUtils.grey.withOpacity(0.86),
                    fontWeight: FontWeight.bold,
                  ),
                  Container(width: 50),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    title: 'Communication option'.toUpperCase(),
                    textAlign: TextAlign.start,
                    fontSize: 14,
                    textColor: ColorUtils.black.withOpacity(0.7),
                    fontWeight: FontWeight.w600,
                  ),
                  VerticalSpace(height: 5),
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          color: ColorUtils.white,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSelectableContainer(
                              title: "Multi Clear",
                              imagePath: 'assets/room_layout/room_layout2.png',
                              option: "multi_clear",
                            ),
                            SizedBox(width: 20),
                            _buildSelectableContainer(
                              title: "Send to Next Screen",
                              imagePath: 'assets/room_layout/room_layout1.png',
                              option: "send_next",
                            ),
                          ],
                        ),
                        // child: Row(
                        //   crossAxisAlignment: CrossAxisAlignment.start,
                        //   children: [
                        //     /// user jis bhi container pe click karega ush container me shadow dikhana chaiye border hat jana chaiye border: Border.all(color: ColorUtils.black.withOpacity(0.3),width: 1.2) jo select nhi hai usi pe border dikhna chaiye
                        //     /// select hai tabhi ye image dikhe image: DecorationImage(image: AssetImage('assets/room_layout/room_layout1.png'),fit: BoxFit.fill)
                        //     /// user jo bhi select kare uska value ko store kar lena hai :- multi clear ,send to next screen
                        //     Expanded(
                        //       child: Container(
                        //         padding: EdgeInsets.only(left: 4,right: 4,top: 10,bottom: 10),
                        //         decoration: BoxDecoration(
                        //             borderRadius: BorderRadius.circular(10),
                        //             color: ColorUtils.white,
                        //             border: Border.all(color: ColorUtils.black.withOpacity(0.3),width: 1.2)
                        //         ),
                        //         child: Column(
                        //           mainAxisAlignment: MainAxisAlignment.center,
                        //           crossAxisAlignment: CrossAxisAlignment.center,
                        //           children: [
                        //             Container(
                        //               height: 100,
                        //               decoration: BoxDecoration(
                        //                   borderRadius: BorderRadius.circular(10),
                        //                   image: DecorationImage(image: AssetImage('assets/room_layout/room_layout2.png'),fit: BoxFit.fill)
                        //               ),
                        //             ),
                        //             VerticalSpace(height: 15),
                        //             TextWidget(
                        //               title:'Multi Clear',
                        //               textAlign: TextAlign.center,
                        //               fontSize: 16,
                        //               textColor: ColorUtils.black.withOpacity(0.8),
                        //               fontWeight: FontWeight.bold ,
                        //             ),
                        //             VerticalSpace(height: 15),
                        //             TextWidget(
                        //               title:'When you clear an order from the screen or individual items from the screen, It will clear from another KDS screen or screens of your choosing on the same network.',
                        //               textAlign: TextAlign.center,
                        //               fontSize: 13,
                        //               textColor:  ColorUtils.black.withOpacity(0.8),
                        //               fontWeight: FontWeight.w600 ,
                        //             ),
                        //             VerticalSpace(height: 15),
                        //             Container(
                        //               height: 25,
                        //               width: 25,
                        //               decoration: BoxDecoration(
                        //                   shape: BoxShape.circle,
                        //                   // border: Border.all(color: ColorUtils.black),
                        //                   image: DecorationImage(image: AssetImage('assets/icons/check_Icon.png'),fit: BoxFit.fill)
                        //               ),
                        //             )
                        //           ],
                        //         ),
                        //       ),
                        //     ),
                        //     HorizontalSpace(width: 20),
                        //     Expanded(
                        //       child: Container(
                        //         padding: EdgeInsets.only(left: 4,right: 4,top: 10,bottom: 10),
                        //         decoration: BoxDecoration(
                        //             borderRadius: BorderRadius.circular(10),
                        //             color: ColorUtils.white,
                        //             border: Border.all(color: ColorUtils.black.withOpacity(0.3),width: 1.2)
                        //         ),
                        //         child: Column(
                        //           mainAxisAlignment: MainAxisAlignment.center,
                        //           crossAxisAlignment: CrossAxisAlignment.center,
                        //           children: [
                        //             Container(
                        //               height: 100,
                        //               decoration: BoxDecoration(
                        //                   borderRadius: BorderRadius.circular(10),
                        //                   image: DecorationImage(image: AssetImage('assets/room_layout/room_layout1.png'),fit: BoxFit.fill)
                        //               ),
                        //             ),
                        //             VerticalSpace(height: 15),
                        //             TextWidget(
                        //               title:'Send to Next Screen',
                        //               textAlign: TextAlign.center,
                        //               fontSize: 16,
                        //               textColor: ColorUtils.black.withOpacity(0.8),
                        //               fontWeight: FontWeight.bold ,
                        //             ),
                        //             VerticalSpace(height: 15),
                        //             TextWidget(
                        //               title:'When you clear an order from the screen or individual items from the screen, It will clear from another KDS screen or screens of your choosing on the same network.',
                        //               textAlign: TextAlign.center,
                        //               fontSize: 13,
                        //               textColor:  ColorUtils.black.withOpacity(0.8),
                        //               fontWeight: FontWeight.w600 ,
                        //             ),
                        //             VerticalSpace(height: 15),
                        //             Container(
                        //               height: 25,
                        //               width: 25,
                        //               decoration: BoxDecoration(
                        //                   shape: BoxShape.circle,
                        //                   // border: Border.all(color: ColorUtils.black),
                        //                   image: DecorationImage(image: AssetImage('assets/icons/check_Icon.png'),fit: BoxFit.fill)
                        //               ),
                        //             )
                        //           ],
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                      ),
                      VerticalSpace(height: 20),
                      Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: ColorUtils.white
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWidget(
                              title: 'Remove Connection',
                              textAlign: TextAlign.start,
                              fontSize: 14,
                              textColor: ColorUtils.black.withOpacity(0.7),
                              fontWeight: FontWeight.w600,
                            ),
                            TextWidget(
                              title: 'Remove-',
                              textAlign: TextAlign.start,
                              fontSize: 14,
                              textColor: ColorUtils.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildSelectableContainer({
    required String title,
    required String imagePath,
    required String option,
  }) {
    bool isSelected = selectedOption == option;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedOption = option;
          });
        },
        child: Container(
          padding: EdgeInsets.only(top: 10,bottom: 10,right: 3,left: 3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
            boxShadow: isSelected ? [BoxShadow(color: Colors.black26, blurRadius: 6)] : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.fill),
                ),
              ),
              SizedBox(height: 15),
              TextWidget(
                title:title,
                textAlign: TextAlign.center,
                fontSize: 16,
                textColor: ColorUtils.black.withOpacity(0.8),
                fontWeight: FontWeight.bold ,
              ),
              VerticalSpace(height: 15),
              TextWidget(
                title:'When you clear an order from the screen or individual items from the screen, It will clear from another KDS screen or screens of your choosing on the same network.',
                textAlign: TextAlign.center,
                fontSize: 13,
                textColor:  ColorUtils.black.withOpacity(0.8),
                fontWeight: FontWeight.w600 ,
              ),
              SizedBox(height: 15),
                Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                    border: Border.all(color: isSelected?Colors.transparent:ColorUtils.black.withOpacity(0.4),width: 1.2),
                    shape: BoxShape.circle,
                    image:isSelected? DecorationImage(
                      image: AssetImage('assets/icons/check_Icon.png'),
                      fit: BoxFit.fill,
                    ):null
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

}


