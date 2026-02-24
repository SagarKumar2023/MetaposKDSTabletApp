import 'package:flutter/material.dart';
import 'package:metaposkds/constant/screen_Size.dart';

class HoldDialogUiTwo extends StatefulWidget {
  @override
  _HoldDialogUiTwoState createState() => _HoldDialogUiTwoState();
}

class _HoldDialogUiTwoState extends State<HoldDialogUiTwo> {
  int? selectedTime;

  final List<String> durations = [
    '5 Minutes',
    '10 Minutes',
    '15 Minutes',
    '30 Minutes',
    '45 Minutes',
    '1 Hour'
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 12,bottom: 12),
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Column(
        children: List.generate(durations.length, (index) {
          bool isSelected = selectedTime == index;
          return Column(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTime = index;
                  });
                },
                child: SizedBox(
                  width: screenWidth(context),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15,bottom: 2),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: 25,
                          width: 25,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected ? Colors.transparent : Colors.white,
                            border: isSelected
                                ? null
                                : Border.all(color: Colors.black.withOpacity(0.2), width: 0.15),
                            image: isSelected
                                ? DecorationImage(
                              image: AssetImage('assets/icons/check_Icon.png'),
                              fit: BoxFit.fill,
                            )
                                : null,
                          ),
                        ),
                        SizedBox(width: 15),
                        Text(
                          durations[index],
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (index != durations.length - 1)
                Divider(color: Colors.grey.withOpacity(0.2)),
            ],
          );
        }),
      ),
    );
  }
}
// Container(
//   margin: EdgeInsets.only(left: 20,right: 20,top: 5,bottom: 20),
//   decoration: BoxDecoration(
//     borderRadius: BorderRadius.circular(10),
//     color: Colors.white,
//   ),
//   child: Column(
//     children: [
//       Padding(
//         padding: const EdgeInsets.only(left: 10,top: 10,right: 10,bottom: 3),
//         child: GestureDetector(
//           onTap: (){},
//           child: Row(
//             crossAxisAlignment:  CrossAxisAlignment.center,
//             children: [
//               Container(
//                 height: 25,
//                 width: 25,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   image: DecorationImage(
//                     image: AssetImage('assets/icons/check_Icon.png'),
//                     fit: BoxFit.fill,
//                   ),
//                   border: Border.all(color: ColorUtils.black.withOpacity(0.2),width: 0.2)
//                 ),
//               ),
//               HorizontalSpace(width: 15),
//               TextWidget(
//                 title:'5 Minutes',
//                 textAlign: TextAlign.start,
//                 fontSize: 16,
//                 textColor: ColorUtils.black,
//                 fontWeight: FontWeight.w300 ,
//               ),
//             ],
//           ),
//         ),
//       ),
//       Divider(color: ColorUtils.grey.withOpacity(0.2),),
//       Padding(
//         padding: const EdgeInsets.only(left: 10,top: 10,right: 10,bottom: 3),
//         child: GestureDetector(
//           onTap: (){},
//           child: Row(
//             crossAxisAlignment:  CrossAxisAlignment.center,
//             children: [
//               Container(
//                 height: 25,
//                 width: 25,
//                 decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     image: DecorationImage(
//                       image: AssetImage('assets/icons/check_Icon.png'),
//                       fit: BoxFit.fill,
//                     ),
//                     border: Border.all(color: ColorUtils.black.withOpacity(0.2),width: 0.2)
//                 ),
//               ),
//               HorizontalSpace(width: 15),
//               TextWidget(
//                 title:'10 Minutes',
//                 textAlign: TextAlign.start,
//                 fontSize: 16,
//                 textColor: ColorUtils.black,
//                 fontWeight: FontWeight.w300 ,
//               ),
//             ],
//           ),
//         ),
//       ),
//       Divider(color: ColorUtils.grey.withOpacity(0.2),),
//       Padding(
//         padding: const EdgeInsets.only(left: 10,top: 10,right: 10,bottom: 3),
//         child: GestureDetector(
//           onTap: (){},
//           child: Row(
//             crossAxisAlignment:  CrossAxisAlignment.center,
//             children: [
//               Container(
//                 height: 25,
//                 width: 25,
//                 decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     image: DecorationImage(
//                       image: AssetImage('assets/icons/check_Icon.png'),
//                       fit: BoxFit.fill,
//                     ),
//                     border: Border.all(color: ColorUtils.black.withOpacity(0.2),width: 0.2)
//
//                 ),
//               ),
//               HorizontalSpace(width: 15),
//               TextWidget(
//                 title:'15 Minutes',
//                 textAlign: TextAlign.start,
//                 fontSize: 16,
//                 textColor: ColorUtils.black,
//                 fontWeight: FontWeight.w300 ,
//               ),
//             ],
//           ),
//         ),
//       ),
//       Divider(color: ColorUtils.grey.withOpacity(0.2),),
//       Padding(
//         padding: const EdgeInsets.only(left: 10,top: 10,right: 10,bottom: 3),
//         child: GestureDetector(
//           onTap: (){},
//           child: Row(
//             crossAxisAlignment:  CrossAxisAlignment.center,
//             children: [
//               Container(
//                 height: 25,
//                 width: 25,
//                 decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     image: DecorationImage(
//                       image: AssetImage('assets/icons/check_Icon.png'),
//                       fit: BoxFit.fill,
//                     ),
//                     border: Border.all(color: ColorUtils.black.withOpacity(0.2),width: 0.2)
//                 ),
//               ),
//               HorizontalSpace(width: 15),
//               TextWidget(
//                 title:'30 Minutes',
//                 textAlign: TextAlign.start,
//                 fontSize: 16,
//                 textColor: ColorUtils.black,
//                 fontWeight: FontWeight.w300 ,
//               ),
//             ],
//           ),
//         ),
//       ),
//       Divider(color: ColorUtils.grey.withOpacity(0.2),),
//       Padding(
//         padding: const EdgeInsets.only(left: 10,top: 10,right: 10,bottom: 3),
//         child: GestureDetector(
//           onTap: (){},
//           child: Row(
//             crossAxisAlignment:  CrossAxisAlignment.center,
//             children: [
//               Container(
//                 height: 25,
//                 width: 25,
//                 decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     image: DecorationImage(
//                       image: AssetImage('assets/icons/check_Icon.png'),
//                       fit: BoxFit.fill,
//                     ),
//                     border: Border.all(color: ColorUtils.black.withOpacity(0.2),width: 0.2)
//                 ),
//               ),
//               HorizontalSpace(width: 15),
//               TextWidget(
//                 title:'45 Minutes',
//                 textAlign: TextAlign.start,
//                 fontSize: 16,
//                 textColor: ColorUtils.black,
//                 fontWeight: FontWeight.w300 ,
//               ),
//             ],
//           ),
//         ),
//       ),
//       Divider(color: ColorUtils.grey.withOpacity(0.2),),
//       Padding(
//         padding: const EdgeInsets.only(left: 10,top: 10,right: 10,bottom: 3),
//         child: GestureDetector(
//           onTap: (){},
//           child: Row(
//             crossAxisAlignment:  CrossAxisAlignment.center,
//             children: [
//               Container(
//                 height: 25,
//                 width: 25,
//                 decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     image: DecorationImage(
//                       image: AssetImage('assets/icons/check_Icon.png'),
//                       fit: BoxFit.fill,
//                     ),
//                     border: Border.all(color: ColorUtils.black.withOpacity(0.2),width: 0.2)
//                 ),
//               ),
//               HorizontalSpace(width: 15),
//               TextWidget(
//                 title:'1 Hour',
//                 textAlign: TextAlign.start,
//                 fontSize: 16,
//                 textColor: ColorUtils.black,
//                 fontWeight: FontWeight.w300 ,
//               ),
//             ],
//           ),
//         ),
//       ),
//     ],
//   ),
// )