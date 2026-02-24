import 'package:flutter/material.dart';
import 'package:metaposkds/DashBoardScreen/Home/Right_Drawer/right_drawer_button.dart';
import 'package:metaposkds/constant/screen_Size.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'AddOnsScreen/AddOnsScreen.dart';
import 'FrontColorScreen/FrontColorScreen.dart';
import 'MessagingScreen/MessagingScreen.dart';
import 'OrderScreen/OrderScreen.dart';
import 'OrderTrackerScreen/OrderTrackerScreen.dart';
import 'PrinterScreen/PrinterScreen.dart';
import 'Routing_screen/Routing_screen.dart';
import 'ScreenCommunicationScreen/ScreenCommunicationScreen.dart';
import 'Sound_Screen/Sound_Screen.dart';
import 'TransitionTimeScreen/TransitionTimeScreen.dart';
import 'display_modes/display_modes.dart';
import 'generalScreen/general_screen.dart';

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> menuItems = [
    {'title': 'General', 'icon': 'assets/icons/general.png', 'widget': GeneralScreen()},
    {'title': 'Display Modes', 'icon': 'assets/icons/display_mode.png', 'widget': DisplayModes()},
    {'title': 'Routing', 'icon': 'assets/icons/routing.png', 'widget': RoutingScreen()},
    {'title': 'Sound', 'icon': 'assets/icons/sound.png', 'widget': SoundScreen()},
    {'title': 'Transition Time', 'icon': 'assets/icons/time.png', 'widget': TransitionTimeScreen()},
    {'title': 'Order', 'icon': 'assets/icons/order.png', 'widget': OrderScreen()},
    {'title': 'Front & Color', 'icon': 'assets/icons/paint-brush.png', 'widget': FrontColorScreen()},
    {'title': 'Messaging', 'icon': 'assets/icons/message.png', 'widget': MessagingScreen()},
    {'title': 'Add-Ons', 'icon': 'assets/icons/add_Ons.png', 'widget': AddOnsScreen()},
    {'title': 'Screen Communication', 'icon': 'assets/icons/screen_coummunication.png', 'widget': ScreenCommunicationScreen()},
    {'title': 'Order Tracker', 'icon': 'assets/icons/order_tracker.png', 'widget': OrderTrackerScreen()},
    {'title': 'Printer', 'icon': 'assets/icons/printer.png', 'widget': PrinterScreen()},
  ];

  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(
        color: Color(0xffd6dbdf),
      ),
      width: double.infinity,
      height: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                      height: screenHeight(context),
                      color: ColorUtils.white,
                      padding: EdgeInsets.all(5),
                      child:SingleChildScrollView(
                        child: Column(
                          children: [
                            RightDrawerButton(
                              title: 'KDS HOME',
                              icon: 'assets/icons/home.png',
                              onTap: () {
                                Navigator.pop(context);
                              },
                            ),
                            VerticalSpace(height: 5),
                            RightDrawerButton(
                              title: 'MATRICS',
                              icon: 'assets/icons/trend.png',
                              onTap: () {  },
                            ),
                            VerticalSpace(height: 5),
                            RightDrawerButton(
                              titleSize: 13,
                              title: 'SUPPORT',
                              icon: 'assets/icons/support.png',
                              onTap: () {  },
                            ),
                            VerticalSpace(height: 5),
                            RightDrawerButton(
                              title: 'LOGOUT',
                              icon: 'assets/icons/leave.png',
                              onTap: () {  },
                            ),
                            VerticalSpace(height: 5),
                          ],
                        ),
                      )
                  ),
                ),
                HorizontalSpace(width: 1),
                Expanded(
                  flex: 2,
                  child: Container(
                    height: MediaQuery.of(context).size.height,
                    color: ColorUtils.white,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextWidget(
                              title: 'Settings',
                              textAlign: TextAlign.start,
                              fontSize: 30,
                              textColor: ColorUtils.grey.withOpacity(0.86),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Container(
                            height: 1,
                            color: ColorUtils.grey.withOpacity(0.2),
                          ),
                          ...List.generate(menuItems.length, (index) {
                            return Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = index;
                                    });
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                    color: selectedIndex == index ? Colors.blue : ColorUtils.white,
                                    child: Row(
                                      children: [
                                        Image(
                                          image: AssetImage(menuItems[index]['icon']),
                                          height: 20,color: selectedIndex == index ? ColorUtils.white:ColorUtils.black.withOpacity(0.8),),
                                        HorizontalSpace(width: 10),
                                        TextWidget(
                                          title: menuItems[index]['title'],
                                          textAlign: TextAlign.start,
                                          fontSize: 16,
                                          textColor: selectedIndex == index ? Colors.white : ColorUtils.grey.withOpacity(0.86),
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 1,
                                  color: ColorUtils.grey.withOpacity(0.2),
                                ),
                              ],
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ),
                HorizontalSpace(width: 1),
                Expanded(
                  flex: 3,
                  child: Container(
                    height: MediaQuery.of(context).size.height,
                    color: ColorUtils.white,
                    child: menuItems[selectedIndex]['widget'],
                  ),
                ),
              ],
            )

          ],
        ),
      ),
    );
  }
}

// Row(
//   children: [
//     Expanded(
//       flex: 1,
//       child: Container(
//         height: screenHeight(context),
//         color: ColorUtils.white,
//           padding: EdgeInsets.all(5),
//           child:SingleChildScrollView(
//             child: Column(
//               children: [
//                 RightDrawerButton(
//                   title: 'KDS HOME',
//                   icon: 'assets/icons/home.png',
//                   onTap: () {  },
//                 ),
//                 VerticalSpace(height: 5),
//                 RightDrawerButton(
//                   title: 'MATRICS',
//                   icon: 'assets/icons/trend.png',
//                   onTap: () {  },
//                 ),
//                 VerticalSpace(height: 5),
//                 RightDrawerButton(
//                   titleSize: 13,
//                   title: 'SUPPORT',
//                   icon: 'assets/icons/support.png',
//                   onTap: () {  },
//                 ),
//                 VerticalSpace(height: 5),
//                 RightDrawerButton(
//                   title: 'LOGOUT',
//                   icon: 'assets/icons/leave.png',
//                   onTap: () {  },
//                 ),
//                 VerticalSpace(height: 5),
//               ],
//             ),
//           )
//       ),
//     ),
//     HorizontalSpace(width: 2),
//     Expanded(
//       flex: 2,
//       child: Container(
//         height: screenHeight(context),
//         color: ColorUtils.white,
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: TextWidget(
//                   title:'Settings',
//                   textAlign: TextAlign.start,
//                   fontSize: 30,
//                   textColor: ColorUtils.grey.withOpacity(0.86),
//                   fontWeight: FontWeight.bold ,
//                 ),
//               ),
//               HorizontalSpace(width: 10),
//               GestureDetector(
//                 onTap: (){},
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/general.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'General',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//               GestureDetector(
//                 onTap: (){},
//
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/routing.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'Routing',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//               GestureDetector(
//                 onTap: (){},
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/sound.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'Sound',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//               GestureDetector(
//                 onTap: (){},
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/time.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'Transition Time',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//               GestureDetector(
//                 onTap: (){},
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/order.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'Order',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//               GestureDetector(
//                 onTap: (){},
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/paint-brush.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'Front & Color',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//               GestureDetector(
//                 onTap: (){},
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/message.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'Messaging',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//               GestureDetector(
//                 onTap: (){},
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/add_Ons.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'Add-Ons',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//               GestureDetector(
//                 onTap: (){},
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/screen_coummunication.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'Screen Communication',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//               GestureDetector(
//                 onTap: (){},
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/order _tracker.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'Order Tracker',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//               GestureDetector(
//                 onTap: (){},
//                 child: Container(
//                   padding: EdgeInsets.only(left: 12,right: 15,top: 10,bottom: 10),
//                   color: Colors.blue,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Image(image: AssetImage('assets/icons/printer.png'),height: 20,),
//                       HorizontalSpace(width: 10),
//                       TextWidget(
//                         title:'Printer',
//                         textAlign: TextAlign.start,
//                         fontSize: 16,
//                         textColor: ColorUtils.grey.withOpacity(0.86),
//                         fontWeight: FontWeight.w400 ,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 height: 2,
//                 color: ColorUtils.grey.withOpacity(0.2),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//     HorizontalSpace(width: 2),
//     Expanded(
//       flex: 3,
//       child: Container(
//         height: screenHeight(context),
//         color: ColorUtils.white,
//       ),
//     )
//   ],
// )
