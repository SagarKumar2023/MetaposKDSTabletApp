import 'package:flutter/material.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/setting_and_more_design/setting_Screen/display_modes/splitDesign.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'classicDesign.dart';

class DisplayUiOne extends StatefulWidget {
  @override
  _DisplayUiOneState createState() => _DisplayUiOneState();
}

class _DisplayUiOneState extends State<DisplayUiOne> {
  String selectedLayout = "Tiled";

  void onLayoutSelected(String layout) {
    setState(() {
      selectedLayout = layout;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(color: Colors.white),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildLayoutOption(
                    "Tiled", "assets/room_layout/room_layout1.png",
                    "Top to bottom, left to right. Ticket fill in where they fit.",
                    "Most tickets on screen."
                ),
                VerticalSpace(height: 5),
                buildLayoutOption(
                    "Classic", "assets/room_layout/room_layout2.png",
                    "Left to right. One horizontal row of tickets.",
                    "Simple, clean"
                ),
                VerticalSpace(height: 5),
                buildLayoutOption(
                    "Split", "assets/room_layout/room_layout1.png",
                    "Left to right in two separate horizontal row of tickets.",
                    "Organized by order type."
                ),
              ],
            ),
          ),
          Container(
            height: 1,
            margin: EdgeInsets.only(left: 8,right: 8,bottom: 2),
            color: Colors.grey.withOpacity(0.4),
          ),
          Container(
            color: ColorUtils.white,
            padding: EdgeInsets.all(10),
            child: selectedLayout == "Tiled"
                ? tiledDesign()
                : selectedLayout == "Classic"
                ? ClassicDesign()
                : Splitdesign(),
          ),
        ],
      ),
    );
  }

  Widget buildLayoutOption(String title, String imagePath, String description, String subDescription) {
    bool isSelected = selectedLayout == title;

    return Expanded(
      child: GestureDetector(
        onTap: () => onLayoutSelected(title),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 4),

          padding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
            border: isSelected ? null : Border.all(color: Colors.black.withOpacity(0.3), width: 1.1),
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
                  image: DecorationImage(
                      image: AssetImage(imagePath), fit: BoxFit.fill),
                ),
              ),
              VerticalSpace(height: 8),
              TextWidget(
                title:title,
                textAlign: TextAlign.center,
                fontSize: 18,
                textColor: ColorUtils.black.withOpacity(0.7),
                fontWeight: FontWeight.bold ,
              ),
              VerticalSpace(height: 3),
              TextWidget(
                title:description,
                textAlign: TextAlign.center,
                fontSize: 14,
                textColor:  ColorUtils.black.withOpacity(0.8),
                fontWeight: FontWeight.w600 ,
              ),
              VerticalSpace(height: 3),
              TextWidget(
                title:subDescription,
                textAlign: TextAlign.center,
                fontSize: 14,
                textColor:  ColorUtils.black.withOpacity(0.9),
                fontWeight: FontWeight.w700 ,
              ),
              VerticalSpace(height: 8),
              Container(
                height: 25,
                width: 25,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: isSelected ? null : Border.all(color: ColorUtils.grey.withOpacity(0.3), width: 1.4),
                  image: isSelected ? DecorationImage(
                    image: AssetImage('assets/icons/check_Icon.png'),
                    fit: BoxFit.fill,
                  ) : null, 
                ),
              )


            ],
          ),
        ),
      ),
    );
  }

  Widget tiledDesign() {
    return Center(child: Text("Tiled Design Selected"));
  }


}
