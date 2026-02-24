import 'package:flutter/material.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/LeftHoldsScreen.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/Pause_screen/pause_screen.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/online_screen/online_screen.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/open_screen/open_screen.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/recall_design.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/setting_and_more_design/setting_Screen/ScreenCommunicationScreen/send_to_next_screen.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/setting_and_more_design/setting_Screen/setting_Screen.dart';
import 'package:metaposkds/DashBoardScreen/Home/orderIsReadyForPickup/orderIsReadyForPickup.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/screen_Size.dart';
import 'package:metaposkds/provide/HoldAndReleaseItemProvider.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:provider/provider.dart';

class LeftDrawer extends StatefulWidget {
  final Function(Widget) onItemSelected;

  const LeftDrawer({super.key, required this.onItemSelected});

  @override
  State<LeftDrawer> createState() => _LeftDrawerState();
}

class _LeftDrawerState extends State<LeftDrawer> {
  String selectedItem = "";
  Widget selectedUI = Container();
  void showCustomDialog(String title) {
    Widget customContent;

    switch (title) {

      case "Recall":
        customContent =RecallDesign();
        break;

      case "Holds":
        customContent =LeftHoldsScreen();
        break;

      case "Pause":
        customContent = PauseScreen();
        break;

      case "Settings & More":
        customContent = SettingsScreen();
        break;

      default:
        customContent = Text("This is a custom dialog for $title.");
    }

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10)
        ),
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child:customContent,
      ),
    );
  }
  // Widget buildDrawerButton({
  //   required String title,
  //   required IconData? icon,
  //   required bool showDialogOnClick,
  //   required Widget? newBodyUI,
  // }) {
  //   return GestureDetector(
  //     onTap: () {
  //       setState(() {
  //         selectedItem = title;
  //         if (showDialogOnClick) {
  //           showCustomDialog(title);
  //         } else if (newBodyUI != null) {
  //           widget.onItemSelected(newBodyUI);
  //         }
  //       });
  //     },
  //     child: Container(
  //       width: screenWidth(context)*0.20,
  //       padding: EdgeInsets.all(10),
  //       margin: EdgeInsets.only(bottom: 8),
  //       decoration: BoxDecoration(
  //         borderRadius: BorderRadius.circular(5),
  //         color: selectedItem == title ? ColorUtils.orange.withOpacity(0.8): ColorUtils.grey.withOpacity(0.3),
  //       ),
  //       child: Column(
  //         children: [
  //           if (icon != null) Icon(icon, color: selectedItem == title ? ColorUtils.white :ColorUtils.black),/// yaha me main apne according icon bhi le sakta hu. text bhi le sakta hu
  //           TextWidget(
  //             title:title.toUpperCase(),
  //             textAlign: TextAlign.start,
  //             fontSize: 13,
  //             textColor:selectedItem == title ? ColorUtils.white : ColorUtils.black,
  //             fontWeight: FontWeight.bold ,
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
  Widget buildDrawerButton({
    required String title,
    IconData? icon,
    String? iconText,
    required bool showDialogOnClick,
    Widget? newBodyUI,
  }) {
    bool isSelected = selectedItem == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedItem = title;
          if (showDialogOnClick) {
            showCustomDialog(title);
          } else if (newBodyUI != null) {
            widget.onItemSelected(newBodyUI);
          }
        });
      },
      child: Container(
        width: screenWidth(context) * 0.20,
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: isSelected
              ? ColorUtils.orange.withOpacity(0.8)
              : ColorUtils.grey.withOpacity(0.3),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null)
              Icon(icon, color: isSelected ? ColorUtils.white : ColorUtils.black)
            else if (iconText != null)
              TextWidget(
                title: iconText,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                textColor: isSelected ? ColorUtils.white : ColorUtils.black,
              ),

            TextWidget(
              title: title.toUpperCase(),
              textAlign: TextAlign.center,
              fontSize: 13,
              textColor: isSelected ? ColorUtils.white : ColorUtils.black,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }


  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Drawer(
        shadowColor: Colors.transparent,
        surfaceTintColor: Color(0xff307D7E),
        backgroundColor: Color(0xff307D7E),
        elevation: 0,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0)
        ),
        width: screenWidth(context)*0.22,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(top: 15,right: 8,bottom: 8,left: 8),
            child: Column(
              children: [
                Consumer<HoldAndReleaseItemProvider>(
                  builder: (context, provider, child) {
                    return buildDrawerButton(
                      title: "Open",
                      // icon: Icons.lock_open,
                      iconText: "${provider.totalWidgets}",
                      showDialogOnClick: false,
                      newBodyUI: OpenScreen(),
                    );
                  },
                ),

                buildDrawerButton(
                  title: "Online",
                  icon: Icons.cloud_outlined,
                  showDialogOnClick: false,
                  newBodyUI: OnlineScreen(),
                ),
                buildDrawerButton(
                  title: "Take Out View",
                  icon: Icons.compare_arrows,
                  showDialogOnClick: false,
                  newBodyUI: SendToNextScreen(),
                ),
                buildDrawerButton(
                  title: "Recall",
                  icon: Icons.refresh,
                  showDialogOnClick: true,
                  newBodyUI: null,
                ),
                Stack(
                  alignment: Alignment.topLeft,
                  children: [
                    buildDrawerButton(
                      title: "Holds",
                      icon: Icons.timer,
                      showDialogOnClick: true,
                      newBodyUI: null,
                    ),

                    Consumer<HoldAndReleaseItemProvider>(
                      builder: (context, provider, child) {
                        if (provider.removedCount == 0) {
                          return SizedBox();
                        }
                        return Container(
                          height: 25,
                          width: 25,
                          margin: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: Center(
                            child: TextWidget(
                              title: provider.removedCount.toString(),
                              textAlign: TextAlign.start,
                              fontSize: 12,
                              textColor: ColorUtils.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                buildDrawerButton(
                  title: "Pause",
                  icon: Icons.pause,
                  showDialogOnClick: true,
                  newBodyUI: null,
                ),
                buildDrawerButton(
                  title: "Settings & More",
                  icon: Icons.settings,
                  showDialogOnClick: true,
                  newBodyUI: null,
                ),
                buildDrawerButton(
                  title: "Order is Ready for pickup sms",
                  icon: Icons.settings,
                  showDialogOnClick: false,
                  newBodyUI: OrderIsReadyForPickupSMS(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}