import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/ToGo_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/curb_Side_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/delivery_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/drive_Thrus_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/for_Here_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/pickup_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/setting_and_more_design/setting_Screen/ScreenCommunicationScreen/see_send_to%20next_screen_ui.dart';

class SendToNextScreen extends StatefulWidget {
  const SendToNextScreen({super.key});

  @override
  State<SendToNextScreen> createState() => _SendToNextScreenState();
}

class _SendToNextScreenState extends State<SendToNextScreen> {
  List<Widget> uiWidgets = [
    PickupUi(),
    TogoUi(),
    DeliveryUi(),
    CurbSideUi(),
    ForHereUi(),
    DriveThrusUi(),
  ];

  List<Widget> removedWidgets = [];

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Padding(
          padding: EdgeInsets.all(10),
          child: MasonryGridView.builder(
            controller: ScrollController(keepScrollOffset: false),
            gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            itemCount: uiWidgets.length,
            itemBuilder: (BuildContext context, int index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    removedWidgets.add(uiWidgets[index]);
                    uiWidgets.removeAt(index);
                  });
                },
                child: uiWidgets[index],
              );
            },
          ),
        ),
        IconButton(
          icon: const Icon(Icons.remove_red_eye,color: Colors.white,),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SeeSendToNextScreenUi(removedWidgets),
              ),
            );
          },
        ),
      ],
    );
  }
}

