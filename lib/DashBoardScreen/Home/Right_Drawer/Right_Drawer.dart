import 'package:flutter/material.dart';
import 'package:metaposkds/provide/HoldAndReleaseItemProvider.dart';
import 'package:provider/provider.dart';
import '../../../constant/color_Utils.dart';
import '../../../constant/spacer.dart';
import 'right_drawer_button.dart';

class RightDrawer extends StatelessWidget {
  final VoidCallback onToFront;
  final VoidCallback onForward;
  final VoidCallback onBackward;
  final VoidCallback onToBack;
  final VoidCallback onHold;

  const RightDrawer({
    Key? key,
    required this.onToFront,
    required this.onForward,
    required this.onBackward,
    required this.onToBack,
    required this.onHold,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Material(
        color: Colors.white,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.2,
          height: MediaQuery.of(context).size.height,
          padding: EdgeInsets.all(5),
          child: SingleChildScrollView(
            child: Column(
              children: [
                RightDrawerButton(
                  title: 'to front',
                  icon: 'assets/icons/toFront_icon.png',
                  onTap: onToFront,
                ),
                VerticalSpace(height: 5),
                // RightDrawerButton(
                //   title: 'forward',
                //   icon: 'assets/icons/forward_icon.png',
                //   onTap: onForward,
                // ),
                Consumer<HoldAndReleaseItemProvider>(builder: (context, provider, child) {
                  return RightDrawerButton(
                    title: 'forward',
                    icon: 'assets/icons/forward_icon.png',
                    onTap: provider.nextWidget,
                  );
                },),

                VerticalSpace(height: 5),
                // RightDrawerButton(
                //   title: 'backward',
                //   icon: 'assets/icons/backward_icon.png',
                //   onTap: onBackward,
                // ),
                Consumer<HoldAndReleaseItemProvider>(builder: (context, provider, child) {
                  return  RightDrawerButton(
                    title: 'backward',
                    icon: 'assets/icons/backward_icon.png',
                    onTap: provider.previousWidget,
                  );
                },),
                VerticalSpace(height: 5),
                RightDrawerButton(
                  title: 'to back',
                  icon: 'assets/icons/toBack_icon.png',
                  onTap: onToBack,
                ),
                VerticalSpace(height: 5),
                Container(
                  width: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color:ColorUtils.grey.withOpacity(0.3),
                  ),
                  child: ElevatedButton(
                    onPressed: onHold,
                    style: ElevatedButton.styleFrom(
                      surfaceTintColor: Colors.grey.withOpacity(0.3),
                      elevation: 0,
                      backgroundColor: Colors.grey.withOpacity(0.3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(Icons.timer_rounded, color: Colors.black.withOpacity(0.8), size: 30),
                          Text(
                            'HOLD',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void openRightDrawer(BuildContext context, {
  required VoidCallback onToFront,
  required VoidCallback onForward,
  required VoidCallback onBackward,
  required VoidCallback onToBack,
  required VoidCallback onHold,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.transparent,
    builder: (BuildContext context) {
      return RightDrawer(
        onToFront: onToFront,
        onForward: onForward,
        onBackward: onBackward,
        onToBack: onToBack,
        onHold: onHold,
      );
    },
  );
}
