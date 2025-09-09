import 'package:get/get.dart';
import 'package:milk_tracker/database/objectbox.dart';

import '../view_models/home_page_view_model.dart';

class HomePageBinding extends Bindings{
  @override
  void dependencies(){
    Get.put(HomePageViewModel());
  }
}