import 'package:flutter/material.dart';
import 'package:metaposkds/constant/color_Utils.dart';
import 'package:metaposkds/constant/spacer.dart';
import 'package:metaposkds/widgets/my_Text.dart';
import 'OrderBumped.dart';
import 'OrderReady.dart';
import 'OrderReceived.dart';

class MessagingScreen extends StatefulWidget {
  const MessagingScreen({super.key});

  @override
  State<MessagingScreen> createState() => _MessagingScreenState();
}

class _MessagingScreenState extends State<MessagingScreen> {
  String? _selectedScreen;

  void _navigateToScreen(String? screen) {
    setState(() {
      _selectedScreen = screen;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedScreen == 'OrderReceived') {
      return OrderReceived(onBack: () => _navigateToScreen(null));
    } else if (_selectedScreen == 'OrderBumped') {
      return OrderBumped(onBack: () => _navigateToScreen(null));
    } else if (_selectedScreen == 'OrderReady') {
      return OrderReady(onBack: () => _navigateToScreen(null));
    }

    return Container(
      color: Color(0xffd6dbdf),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(
                  top: 18,bottom: 15,left: 10,right: 10
              ),
              color: ColorUtils.white,
              child: Center(
                child: TextWidget(
                  title: 'Messaging',
                  textAlign: TextAlign.start,
                  fontSize: 18,
                  textColor: ColorUtils.grey.withOpacity(0.86),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: ColorUtils.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        _buildOption(
                          title: 'Order Received SMS',
                          onTap: () => _navigateToScreen('OrderReceived'),
                        ),
                        _divider(),
                        _buildOption(
                          title: 'Order Bumped from KDS Screen SMS',
                          onTap: () => _navigateToScreen('OrderBumped'),
                        ),
                        _divider(),
                        _buildOption(
                          title: 'Order is Ready for Pick Up SMS',
                          onTap: () => _navigateToScreen('OrderReady'),
                        ),
                      ],
                    ),
                  ),
                  VerticalSpace(height: 10),
                  TextWidget(
                    title: 'Important: Text notifications are billed at \$0.0075 USD per message. You will be charged monthly for text usage on top of your Fresh KDS subscription.',
                    textAlign: TextAlign.start,
                    fontSize: 13,
                    textColor: ColorUtils.black.withOpacity(0.7),
                    fontWeight: FontWeight.w200,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildOption({required String title, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget(
            title: title,
            textAlign: TextAlign.center,
            fontSize: 14,
            textColor: ColorUtils.black.withOpacity(0.9),
            fontWeight: FontWeight.w500,
          ),
          Row(
            children: [
              TextWidget(
                title: 'Off',
                textAlign: TextAlign.center,
                fontSize: 14,
                textColor: ColorUtils.black.withOpacity(0.5),
                fontWeight: FontWeight.bold,
              ),
              HorizontalSpace(width: 3),
              Icon(Icons.arrow_forward_ios, color: ColorUtils.black.withOpacity(0.5), size: 17),
            ],
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      height: 1,
      color: ColorUtils.grey.withOpacity(0.2),
    );
  }
}
