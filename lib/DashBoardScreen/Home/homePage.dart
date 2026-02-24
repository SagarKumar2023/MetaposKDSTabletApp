import 'package:flutter/material.dart';
import 'package:metaposkds/DashBoardScreen/Home/Left_Drawer/Left_Drawer.dart';
import 'package:metaposkds/DashBoardScreen/Home/New_screen/New_screen.dart';
import 'package:metaposkds/DashBoardScreen/Home/Ready_Screen/Ready_Screen.dart';
import 'package:metaposkds/DashBoardScreen/Home/Served_Screen/Served_Screen.dart';
import 'package:metaposkds/constant/screen_Size.dart';
import 'Process_Screen/Process_Screen.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';

class HomePageScreen extends StatefulWidget {
  @override
  _HomePageScreenState createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  Widget selectedUI = ServedScreen();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils.screenBackground,
      key: scaffoldKey,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        toolbarHeight: 0,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(80.0),
          child: Container(
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.only(left: 5,right: 5),
            height: 80,
            width: screenWidth(context),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
             color: Color(0xff12E193),
            ),
            child: Row(
              children: [
                Builder(
                    builder: (BuildContext context) {
                      return GestureDetector(
                        onTap: () {
                          scaffoldKey.currentState?.openDrawer();
                        },
                        child: Container(
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(4)),
                              color: ColorUtils.grapGrey
                          ),
                          child: Center(
                            child: Icon(
                              Icons.menu,
                              color:  Colors.white.withOpacity(0.85),
                              size: 40,
                            ),
                          ),
                        ),
                      );
                    }
                ),
                HorizontalSpace(width: 8),
                Container(
                  height: 70,
                  width: screenWidth(context)*0.3,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                      color: Color(0xff36454F)
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(4)),
                            color: Color(0xffE41B17),
                            image: DecorationImage(image: AssetImage('assets/images/food.jpg'),fit: BoxFit.fill)
                        ),
                      ),
                      Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextWidget(
                                  title:'Register 01',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.white,
                                  fontWeight: FontWeight.bold ,
                                ),
                                TextWidget(
                                  title:'CBD Square',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.white.withOpacity(0.8),
                                  fontWeight: FontWeight.w500 ,
                                ),
                              ],
                            ),
                          )
                      )
                    ],
                  ),
                ),
                Spacer(),
                GestureDetector(
                  onTap: (){
                    setState(() {
                      selectedUI = NewScreen();
                    });
                  },
                  child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                        color: ColorUtils.red
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextWidget(
                          title:'2',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.white,
                          fontWeight: FontWeight.bold ,
                        ),
                        TextWidget(
                          title:'New',
                          textAlign: TextAlign.start,
                          fontSize: 15,
                          textColor: ColorUtils.white,
                          fontWeight: FontWeight.bold ,
                        ),
                      ],
                    ),
                  ),
                ),
                HorizontalSpace(width: 8),
                GestureDetector(
                  onTap: (){
                    setState(() {
                      selectedUI = ProcessScreen();
                    });
                  },
                  child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                        color: ColorUtils.orange
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextWidget(
                          title:'1',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.white,
                          fontWeight: FontWeight.bold ,
                        ),
                        TextWidget(
                          title:'Process',
                          textAlign: TextAlign.start,
                          fontSize: 15,
                          textColor: ColorUtils.white,
                          fontWeight: FontWeight.bold ,
                        ),
                      ],
                    ),
                  ),
                ),
                HorizontalSpace(width: 8),
                GestureDetector(
                  onTap: (){
                    setState(() {
                      selectedUI = ReadyScreen();
                    });
                  },
                  child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                        color: ColorUtils.green
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextWidget(
                          title:'1',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.white,
                          fontWeight: FontWeight.bold ,
                        ),
                        TextWidget(
                          title:'Ready',
                          textAlign: TextAlign.start,
                          fontSize: 15,
                          textColor: ColorUtils.white,
                          fontWeight: FontWeight.bold ,
                        ),
                      ],
                    ),
                  ),
                ),
                HorizontalSpace(width: 8),
                GestureDetector(
                  onTap: (){
                    setState(() {
                      selectedUI = ServedScreen();
                    });
                  },
                  child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                        color: ColorUtils.grapGrey
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextWidget(
                          title:'28',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                          textColor: ColorUtils.white,
                          fontWeight: FontWeight.bold ,
                        ),
                        TextWidget(
                          title:'Served',
                          textAlign: TextAlign.start,
                          fontSize: 15,
                          textColor: ColorUtils.white,
                          fontWeight: FontWeight.bold ,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      drawer: LeftDrawer(
        onItemSelected: (newUI) {
          setState(() {
            selectedUI = newUI;
          });
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: selectedUI,
      ),
    );
  }
}
