import 'package:get/get.dart';

import '../database/objectbox.dart';
import '../models/milk.dart';

class HistoryViewModel extends GetxController{
  ObjectBox objectBox;
  HistoryViewModel({required this.objectBox});
 RxList<Milk> milkHistory = <Milk>[].obs;
@override
  void onInit(){
  super.onInit();
  loadData();
}

void loadData(){
  milkHistory.assignAll(objectBox.getAllRecord());
}
}