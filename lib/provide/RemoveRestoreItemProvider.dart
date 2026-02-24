import 'package:flutter/material.dart';

class RemoveRestoreItemProvider with ChangeNotifier {
  List<int> _items = List.generate(20, (index) => index);
  List<int> get items => _items;

  List<int> _removedItems = [];
  List<int> get removedItems => _removedItems;

  void removeItem(int index) {
    _removedItems.add(_items[index]);
    _items.removeAt(index);
    notifyListeners();
  }

  void restoreItem(int index) {
    if (_removedItems.contains(index)) {
      _items.add(index);
      _removedItems.remove(index);
      notifyListeners();
    }
  }

  void restoreAllItems() {
    _items.addAll(_removedItems);
    _removedItems.clear();
    notifyListeners();
  }
}
