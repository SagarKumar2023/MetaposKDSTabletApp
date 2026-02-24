import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class SeeSendToNextScreenUi extends StatelessWidget {
  final List<Widget> removedWidgets;

  const SeeSendToNextScreenUi(this.removedWidgets, {super.key});

  @override
  Widget build(BuildContext context) {
    return removedWidgets.isEmpty
        ? const Center(child: Text("No items removed"))
        :SafeArea(
          child: Padding(
                padding: EdgeInsets.all(10),
                child: MasonryGridView.builder(
          controller: ScrollController(keepScrollOffset: false),
          gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
          ),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          itemCount:removedWidgets.length,
          itemBuilder: (BuildContext context, int index) {
            return removedWidgets[index];
          },
                ),
              ),
        );
  }
}