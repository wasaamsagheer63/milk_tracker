import 'package:flutter/cupertino.dart';
import 'package:milk_tracker/view_models/home_page_view_model.dart';

import '../database/objectbox.dart';
import '../views/dashboard_view.dart';

class ScreenSelection{
  Widget showScreen(HomePageViewModel controller,ObjectBox objectBox){
    if(controller.currentIndex.value == 0){
      return DashBoardView(objectBox: objectBox,);
    }
    else if(controller.currentIndex == 1){
      return DashBoardView(objectBox: objectBox,);
    }
    else if(controller.currentIndex == 2){
      return DashBoardView(objectBox: objectBox,);
    }
    else if(controller.currentIndex == 3){
      return DashBoardView(objectBox: objectBox,);
    }
    else {
      return DashBoardView(objectBox: objectBox,);
    }

  }
}