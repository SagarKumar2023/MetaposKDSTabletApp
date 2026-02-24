import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/pickup_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/ToGo_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/curb_Side_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/delivery_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/drive_Thrus_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/for_Here_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/pickup_Ui.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/provide/HoldAndReleaseItemProvider.dart';
import 'package:provider/provider.dart';


class OpenScreen extends StatefulWidget {
  const OpenScreen({super.key});

  @override
  State<OpenScreen> createState() => _OpenScreenState();
}

class _OpenScreenState extends State<OpenScreen> {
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
    return Consumer<HoldAndReleaseItemProvider>(builder: (context, provider, child) {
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
            itemCount: provider.uiWidgets.length,
            itemBuilder: (BuildContext context, int index) {
              bool isHighlighted = index == provider.highlightedIndex;
              return GestureDetector(
                onTap: () {},
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(
                      color: isHighlighted ? ColorUtils.orange : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: provider.uiWidgets[index],
                ),
              );
            }
        ),
      );
    },);
  }
}
