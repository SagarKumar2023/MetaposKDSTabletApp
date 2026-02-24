import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import '../../../provide/RemoveRestoreItemProvider.dart';
import 'newTableUi.dart';

class NewScreen extends StatefulWidget {
  const NewScreen({super.key});

  @override
  State<NewScreen> createState() => _NewScreenState();
}

class _NewScreenState extends State<NewScreen> {
  @override
  Widget build(BuildContext context) {
    final itemProvider = Provider.of<RemoveRestoreItemProvider>(context);

    return MasonryGridView.builder(
      controller: ScrollController(keepScrollOffset: false),
      gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
      ),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      scrollDirection: Axis.vertical,
      itemCount: itemProvider.items.length,
      itemBuilder: (BuildContext context, int index) {
        return GestureDetector(
          onTap: () {
            itemProvider.removeItem(index);
          },
          child: NewTableUi(),
        );
      },
    );
  }
}