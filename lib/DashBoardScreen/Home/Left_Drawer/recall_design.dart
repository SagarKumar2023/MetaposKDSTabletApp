import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/screen_Size.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:provider/provider.dart';
import '../../../provide/RemoveRestoreItemProvider.dart';
import '../New_screen/newTableUi.dart';

class RecallDesign extends StatefulWidget {

  const RecallDesign({super.key,});

  @override
  State<RecallDesign> createState() => _RecallDesignState();
}

class _RecallDesignState extends State<RecallDesign> {

  @override
  Widget build(BuildContext context) {
    final itemProvider = Provider.of<RemoveRestoreItemProvider>(context);
    return Container(
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: Color(0xffd6dbdf),
          borderRadius: BorderRadius.circular(10)
      ),
      width: double.infinity,
      height: double.infinity,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      topLeft: Radius.circular(10),
                    ),
                    color: ColorUtils.white
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: TextWidget(
                        title:'Close',
                        textAlign: TextAlign.start,
                        fontSize: 14,
                        textColor: Colors.blue,
                        fontWeight: FontWeight.w500 ,
                      ),
                    ),
                    TextWidget(
                      title:'Recall Close Orders',
                      textAlign: TextAlign.start,
                      fontSize: 14,
                      textColor: ColorUtils.black,
                      fontWeight: FontWeight.bold ,
                    ),
                    GestureDetector(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: TextWidget(
                        title:'Clear Orders',
                        textAlign: TextAlign.start,
                        fontSize: 14,
                        textColor: ColorUtils.red,
                        fontWeight: FontWeight.bold ,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  children: [
                    Container(
                      height: 55,
                      width: 160,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: ElevatedButton(
                          onPressed: () {
                            itemProvider.restoreAllItems();
                          },
                          style: ElevatedButton.styleFrom(
                              surfaceTintColor:ColorUtils.white,
                              elevation: 0,
                              backgroundColor:ColorUtils.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              )),
                          child: Center(
                            child: TextWidget(
                              title:'Recall',
                              textAlign: TextAlign.start,
                              fontSize: 16,
                              textColor: Colors.blue,
                              fontWeight: FontWeight.bold ,
                            ),
                          )
                      ),
                    ),
                    HorizontalSpace(width: 15),
                    Expanded(
                      child: Container(
                        height: 55,
                        padding: EdgeInsets.only(left: 15,right: 15,bottom: 5,top: 5),
                        decoration: BoxDecoration(
                          color: ColorUtils.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWidget(
                              title:'Andy|PICKUP 04/20/2024 1:17:20 PM',
                              textAlign: TextAlign.start,
                              fontSize: 14,
                              textColor: ColorUtils.black,
                              fontWeight: FontWeight.w500 ,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                TextWidget(
                                  title:'Dark Roast Coffee',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black.withOpacity(0.5),
                                  fontWeight: FontWeight.bold ,
                                ),
                                HorizontalSpace(width: 5),
                                Icon(Icons.keyboard_arrow_down_outlined,color: ColorUtils.black.withOpacity(0.5),size: 20,)
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 400,
                padding: EdgeInsets.all(10),
                width: screenWidth(context),
                child:  MasonryGridView.builder(
                  controller: ScrollController(keepScrollOffset: false),
                  gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  ),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  scrollDirection: Axis.vertical,
                  itemCount: itemProvider.removedItems.length,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      onTap: () {
                        itemProvider.restoreItem(itemProvider.removedItems[index]);
                      },
                      child: NewTableUi(),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}