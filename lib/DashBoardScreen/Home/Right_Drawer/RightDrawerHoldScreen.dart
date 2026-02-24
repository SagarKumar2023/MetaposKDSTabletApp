import 'package:flutter/material.dart';
import 'package:metaposkds/provide/HoldAndReleaseItemProvider.dart';
import 'package:provider/provider.dart';

import 'HoldDialogUiOne.dart';
import 'HoldDialogUiTwo.dart';
class RightDrawerHoldScreen {
  static void showHoldDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          insetPadding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              color: Color(0xffd6dbdf),
              borderRadius: BorderRadius.circular(10),
            ),
            margin: EdgeInsets.all(25),
            width: double.infinity,
            height: double.infinity,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 13, vertical: 13),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10),
                        topLeft: Radius.circular(10),
                      ),
                      color: Colors.white,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.blue,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              'Put Order on HoldDialogDesign: ',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Andy|01:15:43PM|PICKUP',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black.withOpacity(0.7),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Consumer<HoldAndReleaseItemProvider>(builder: (context, provider, child) {
                          return   GestureDetector(
                            onTap: (){
                              provider.removeWidget();
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Confirm',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        },),
                      ],
                    ),
                  ),
                  HoldDialogUiOne(),
                  HoldDialogUiTwo(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}




