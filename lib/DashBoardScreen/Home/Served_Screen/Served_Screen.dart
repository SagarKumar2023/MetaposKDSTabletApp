import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:metaposkds/DashBoardScreen/Home/New_screen/newTableUi.dart';
import 'package:metaposkds/DashBoardScreen/Home/Process_Screen/processTableUi.dart';
import 'package:metaposkds/DashBoardScreen/Home/Ready_Screen/readyTableUi.dart';
class ServedScreen extends StatefulWidget {
  const ServedScreen({super.key});

  @override
  State<ServedScreen> createState() => _ServedScreenState();
}

class _ServedScreenState extends State<ServedScreen> {
  @override
  Widget build(BuildContext context) {
    return MasonryGridView.builder(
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
    );
  }
}