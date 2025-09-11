import 'package:flutter/cupertino.dart';
import 'package:milk_tracker/bindings/dash_board_binding.dart';
import 'package:milk_tracker/bindings/history_binding.dart';
import 'package:milk_tracker/view_models/home_page_view_model.dart';

import '../database/objectbox.dart';
import '../views/dashboard_view.dart';
import '../views/history_view.dart';

class ScreenSelection{
  Widget showScreen(HomePageViewModel controller,ObjectBox objectBox){
    if(controller.currentIndex.value == 0){
DashBoardBinding().dependencies();
      return DashBoardView(objectBox: objectBox,);
    }
    else if(controller.currentIndex == 1){
      return DashBoardView(objectBox: objectBox,);
    }
    else if(controller.currentIndex == 2){
      return DashBoardView(objectBox: objectBox,);
    }
    else if(controller.currentIndex.value == 3){
      HistoryBinding(objectBox:objectBox).dependencies();
      return HistoryView(objectBox: objectBox,);
    }
    else {
      return DashBoardView(objectBox: objectBox,);
    }

  }
}