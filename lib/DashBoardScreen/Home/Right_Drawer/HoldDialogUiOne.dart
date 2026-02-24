import 'package:flutter/material.dart';

class HoldDialogUiOne extends StatefulWidget {
  @override
  _HoldDialogUiOneState createState() => _HoldDialogUiOneState();
}

class _HoldDialogUiOneState extends State<HoldDialogUiOne> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: selectedIndex != -1 ? [BoxShadow(color: Colors.black26, blurRadius: 10, spreadRadius: 2)] : [],
      ),
      child: Row(
        children: List.generate(3, (index) {
          return Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                    border: selectedIndex == index ? null : Border.all(
                      color: Colors.black.withOpacity(0.1),
                      width: 1.2,
                    ),
                    boxShadow: selectedIndex == index ? [BoxShadow(color: Colors.black26, blurRadius: 10, spreadRadius: 2)] : [],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image(
                        image: AssetImage(getIconPath(index)),
                        height: 100,
                      ),
                      SizedBox(height: 8),
                      Text(
                        getTitle(index),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 8),
                      Container(
                        height: 25,
                        width: 25,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: selectedIndex == index ? null : Border.all(color: Colors.black.withOpacity(0.3),width: 1.5),
                          image: selectedIndex == index ? DecorationImage(
                            image: AssetImage('assets/icons/check_Icon.png'),
                            fit: BoxFit.fill,
                          )
                              : null, // Show image only if selected
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  String getIconPath(int index) {
    switch (index) {
      case 0:
        return 'assets/icons/quick_set_time_icon.png';
      case 1:
        return 'assets/icons/custom_timer_icon.png';
      case 2:
        return 'assets/icons/custom_date_time_icon.png';
      default:
        return '';
    }
  }

  String getTitle(int index) {
    switch (index) {
      case 0:
        return 'Quick Set Time\n(select from present times)';
      case 1:
        return 'Custom Timer\n(Set amount of time hh:mm)';
      case 2:
        return 'Custom Date/Time\n(Select date & time)';
      default:
        return '';
    }
  }
}

// Container(
//   margin: EdgeInsets.all(20),
//   padding: EdgeInsets.all(15),
//   decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(10),
//       color: ColorUtils.white
//   ),
//   child: Row(
//     children: [
//       Expanded(
//         child: Container(
//           padding: EdgeInsets.all(10),
//           decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               color: ColorUtils.white,
//               border: Border.all(color: ColorUtils.black.withOpacity(0.3),width: 1.2)
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Image(image: AssetImage('assets/icons/quick_set_time_icon.png'),height: 100,),
//               // Icon(Icons.cloud_outlined,color: ColorUtils.black.withOpacity(0.6),),
//               TextWidget(
//                 title:'Quick Set Time\n(select from present times)',
//                 textAlign: TextAlign.center,
//                 fontSize: 13,
//                 textColor: ColorUtils.black,
//                 fontWeight: FontWeight.w600 ,
//               ),
//               VerticalSpace(height: 8),
//               Container(
//                 height: 25,
//                 width: 25,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   // border: Border.all(color: ColorUtils.black),
//                   image: DecorationImage(image: AssetImage('assets/icons/check_Icon.png'),fit: BoxFit.fill)
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//       HorizontalSpace(width: 15),
//       Expanded(
//         child: Container(
//           padding: EdgeInsets.all(10),
//           decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               color: ColorUtils.white,
//               border: Border.all(color: ColorUtils.black.withOpacity(0.3),width: 1.2)
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Image(image: AssetImage('assets/icons/custom_timer_icon.png'),height: 100,),
//               // Icon(Icons.cloud_outlined,color: ColorUtils.black.withOpacity(0.6),),
//               TextWidget(
//                 title:'Custom Timer\n(Set amount of time hh:mm)',
//                 textAlign: TextAlign.center,
//                 fontSize: 13,
//                 textColor: ColorUtils.black,
//                 fontWeight: FontWeight.w600 ,
//               ),
//               VerticalSpace(height: 8),
//               Container(
//                 height: 25,
//                 width: 25,
//                 decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     // border: Border.all(color: ColorUtils.black),
//                     image: DecorationImage(image: AssetImage('assets/icons/check_Icon.png'),fit: BoxFit.fill)
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//       HorizontalSpace(width: 15),
//       Expanded(
//         child: Container(
//           padding: EdgeInsets.all(10),
//           decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               color: ColorUtils.white,
//               border: Border.all(color: ColorUtils.black.withOpacity(0.3),width: 1.2)
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Image(image: AssetImage('assets/icons/custom_date_time_icon.png'),height: 100,),
//               // Icon(Icons.cloud_outlined,color: ColorUtils.black.withOpacity(0.6),),
//               TextWidget(
//                 title:'Custom Date/Time\n(Select date & time)',
//                 textAlign: TextAlign.center,
//                 fontSize: 13,
//                 textColor: ColorUtils.black,
//                 fontWeight: FontWeight.w600 ,
//               ),
//               VerticalSpace(height: 8),
//               Container(
//                 height: 25,
//                 width: 25,
//                 decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     // border: Border.all(color: ColorUtils.black),
//                     image: DecorationImage(image: AssetImage('assets/icons/check_Icon.png'),fit: BoxFit.fill)
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     ],
//   ),
// ),


