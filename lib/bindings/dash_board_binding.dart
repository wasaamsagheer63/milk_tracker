import 'package:get/get.dart';
import 'package:milk_tracker/database/objectbox.dart';
import 'package:milk_tracker/view_models/dash_board_view_model.dart';

import '../view_models/home_page_view_model.dart';

class DashBoardBinding extends Bindings{
  @override
  void dependencies(){
    Get.put(ObjectBox())
    Get.put(DashBoardViewModel());
  }
}