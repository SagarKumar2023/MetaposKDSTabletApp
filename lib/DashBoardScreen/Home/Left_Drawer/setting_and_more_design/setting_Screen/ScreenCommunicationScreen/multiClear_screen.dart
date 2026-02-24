import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/ToGo_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/curb_Side_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/delivery_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/drive_Thrus_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/for_Here_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/pickup_Ui.dart';

class MultiClearScreen extends StatefulWidget {
  const MultiClearScreen({super.key});

  @override
  State<MultiClearScreen> createState() => _MultiClearScreenState();
}

class _MultiClearScreenState extends State<MultiClearScreen> {
  List<Widget> uiWidgets = [
    PickupUi(),
    TogoUi(),
    DeliveryUi(),
    CurbSideUi(),
    ForHereUi(),
    DriveThrusUi(),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.zero,
      child: MasonryGridView.builder(
        controller: ScrollController(keepScrollOffset: false),
        gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        scrollDirection: Axis.vertical,
        itemCount: uiWidgets.length,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                uiWidgets.removeAt(index);
              });
            },
            child: uiWidgets[index],
          );
        },
      ),
    );
  }
}
