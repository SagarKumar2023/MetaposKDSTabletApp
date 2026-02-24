import 'package:flutter/material.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/pickup_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/ToGo_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/curb_Side_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/delivery_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/drive_Thrus_Ui.dart';
import 'package:metaposkds/DashBoardScreen/Home/Delivery_Type/for_Here_Ui.dart';

class HoldAndReleaseItemProvider extends ChangeNotifier {
  int get totalWidgets => _uiWidgets.length;

  final List<Widget> _uiWidgets = [
    PickupUi(),
    TogoUi(),
    DeliveryUi(),
    CurbSideUi(),
    ForHereUi(),
    DriveThrusUi(),
  ];

  int _highlightedIndex = -1;
  final List<Widget> _removedWidgets = [];

  List<Widget> get uiWidgets => _uiWidgets;
  int get highlightedIndex => _highlightedIndex;
  int get removedCount => _removedWidgets.length;

  void nextWidget() {
    if (_uiWidgets.isEmpty) return;
    _highlightedIndex = (_highlightedIndex + 1) % _uiWidgets.length;
    notifyListeners();
  }

  void previousWidget() {
    if (_uiWidgets.isEmpty) return;
    _highlightedIndex = (_highlightedIndex - 1 + _uiWidgets.length) % _uiWidgets.length;
    notifyListeners();
  }

  void removeWidget() {
    if (_highlightedIndex != -1 && _uiWidgets.isNotEmpty) {
      _removedWidgets.add(_uiWidgets.removeAt(_highlightedIndex));
      _highlightedIndex = _uiWidgets.isNotEmpty ? _highlightedIndex % _uiWidgets.length : -1;
      notifyListeners();
    }
  }

  void restoreWidget() {
    if (_removedWidgets.isNotEmpty) {
      _uiWidgets.add(_removedWidgets.removeLast());
      notifyListeners();
    }
  }
}

