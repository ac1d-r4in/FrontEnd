import 'package:flutter/material.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class ListViewScrollController {
  late ItemScrollController itemScrollController;
  late bool _isScrollable;
  VoidCallback updateListState = () {};
  void setFunction(VoidCallback func) {
    updateListState = func;
  }

  ListViewScrollController() {
    _isScrollable = true;
    itemScrollController = ItemScrollController();
  }

  ScrollPhysics getScrollPhysics() {
    return _isScrollable
        ? BouncingScrollPhysics()
        : NeverScrollableScrollPhysics();
  }

  void changeScrollPhysics() {
    _isScrollable = !_isScrollable;
    updateListState();
  }
}