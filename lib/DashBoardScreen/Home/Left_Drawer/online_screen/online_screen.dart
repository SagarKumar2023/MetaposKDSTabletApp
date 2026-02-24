import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:metaposkds/DashBoardScreen/Home/New_screen/newTableUi.dart';
import 'package:metaposkds/DashBoardScreen/Home/Process_Screen/processTableUi.dart';
import 'package:metaposkds/DashBoardScreen/Home/Ready_Screen/readyTableUi.dart';
import 'package:flutter/material.dart';

class OnlineScreen extends StatefulWidget {
  const OnlineScreen({super.key});

  @override
  State<OnlineScreen> createState() => _OnlineScreenState();
}

class _OnlineScreenState extends State<OnlineScreen> {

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
        itemCount: 10,
        itemBuilder: (BuildContext context, int index) {
          if (index % 3 == 0) {
            return ProcessTableUi();
          } else if (index % 3 == 1) {
            return ReadyTableUi();
          } else {
            return NewTableUi();
          }
        },
      ),
    );
  }
}


