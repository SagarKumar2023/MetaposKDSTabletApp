import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'package:flutter/material.dart';
class FrontColorScreen extends StatefulWidget {
  const FrontColorScreen({super.key});

  @override
  State<FrontColorScreen> createState() => _FrontColorScreenState();
}

class _FrontColorScreenState extends State<FrontColorScreen> {
  List<String> sizes = ['Small', 'Medium', 'Large', 'Extra Large'];
  String selectedSize = 'Large';

  void _selectSize(String size) {
    setState(() {
      selectedSize = size;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffd6dbdf),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 5),
              color: ColorUtils.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(width: 50,),
                  TextWidget(
                    title: 'Fonts & Colors',
                    textAlign: TextAlign.start,
                    fontSize: 18,
                    textColor: ColorUtils.grey.withOpacity(0.86),
                    fontWeight: FontWeight.bold,
                  ),
                  TextWidget(
                    title: 'Restore Default\nColors',
                    textAlign: TextAlign.center,
                    fontSize: 12,
                    textColor: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    title: 'font size'.toUpperCase(),
                    textAlign: TextAlign.start,
                    fontSize: 14,
                    textColor: ColorUtils.black.withOpacity(0.7),
                    fontWeight: FontWeight.w600,
                  ),
                  VerticalSpace(height: 5),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: Column(
                      children: sizes.map((size) {
                        bool isSelected = selectedSize == size;
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () => _selectSize(size),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Container(
                                      height: 20,
                                      width: 20,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: Colors.black.withOpacity(0.4)),
                                        image: isSelected
                                            ? DecorationImage(
                                          image: AssetImage('assets/icons/check_Icon.png'),
                                          fit: BoxFit.fill,
                                        )
                                            : null,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    TextWidget(
                                      title: size,
                                      textAlign: TextAlign.start,
                                      fontSize: 14,
                                      textColor: ColorUtils.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (size != sizes.last)
                              Container(
                                height: 1,
                                margin: EdgeInsets.only(left: 40),
                                color: Colors.grey.withOpacity(0.4),
                              ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  VerticalSpace(height: 20),
                  TextWidget(
                    title: 'status color'.toUpperCase(),
                    textAlign: TextAlign.start,
                    fontSize: 14,
                    textColor: ColorUtils.black.withOpacity(0.7),
                    fontWeight: FontWeight.w600,
                  ),
                  VerticalSpace(height: 5),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: ColorUtils.white,
                    ),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'On Time',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: ColorUtils.green.withOpacity(0.7)
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 1,
                          margin: EdgeInsets.only(left: 12),
                          color: ColorUtils.grey.withOpacity(0.4),
                        ),
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'Caution',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: ColorUtils.orange
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),

                        Container(
                          height: 1,
                          margin: EdgeInsets.only(left: 12),
                          color: ColorUtils.grey.withOpacity(0.4),
                        ),
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'Last',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: ColorUtils.red.withOpacity(0.6)
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerticalSpace(height: 20),
                  TextWidget(
                    title: 'Order Type'.toUpperCase(),
                    textAlign: TextAlign.start,
                    fontSize: 14,
                    textColor: ColorUtils.black.withOpacity(0.7),
                    fontWeight: FontWeight.w600,
                  ),
                  VerticalSpace(height: 5),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: ColorUtils.white,
                    ),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'For Here',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: ColorUtils.green
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 1,
                          margin: EdgeInsets.only(left: 12),
                          color: ColorUtils.grey.withOpacity(0.4),
                        ),
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'Drive Thrus',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.purpleAccent.withOpacity(0.7)
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),

                        Container(
                          height: 1,
                          margin: EdgeInsets.only(left: 12),
                          color: ColorUtils.grey.withOpacity(0.4),
                        ),
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'CurbSide',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.cyanAccent.withOpacity(0.7)
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 1,
                          margin: EdgeInsets.only(left: 12),
                          color: ColorUtils.grey.withOpacity(0.4),
                        ),
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'TO GO',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: ColorUtils.orange
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 1,
                          margin: EdgeInsets.only(left: 12),
                          color: ColorUtils.grey.withOpacity(0.4),
                        ),
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'Delivery',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.purple.withOpacity(0.7)
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 1,
                          margin: EdgeInsets.only(left: 12),
                          color: ColorUtils.grey.withOpacity(0.4),
                        ),
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'Pickup',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.cyanAccent
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerticalSpace(height: 10),
                  TextWidget(
                    title: 'Control the solid bar under the header',
                    textAlign: TextAlign.start,
                    fontSize: 13,
                    textColor: ColorUtils.black.withOpacity(0.7),
                    fontWeight: FontWeight.w200,
                  ),
                  VerticalSpace(height: 20),
                  TextWidget(
                    title: 'order part text color'.toUpperCase(),
                    textAlign: TextAlign.start,
                    fontSize: 14,
                    textColor: ColorUtils.black.withOpacity(0.7),
                    fontWeight: FontWeight.w600,
                  ),
                  VerticalSpace(height: 5),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: ColorUtils.white,
                    ),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'Main Item',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: ColorUtils.black
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 1,
                          margin: EdgeInsets.only(left: 12),
                          color: ColorUtils.grey.withOpacity(0.4),
                        ),
                        GestureDetector(
                          onTap: (){},
                          child: Container(
                            padding: const EdgeInsets.only(left:12,right: 12,top: 8,bottom: 8),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  title: 'Modifier',
                                  textAlign: TextAlign.start,
                                  fontSize: 14,
                                  textColor: ColorUtils.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.blue
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios,color: ColorUtils.black.withOpacity(0.5),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),


                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
