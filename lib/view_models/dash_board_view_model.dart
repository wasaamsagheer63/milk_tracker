import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:milk_tracker/database/objectbox.dart';

import '../models/milk.dart';

class DashBoardViewModel extends GetxController{


void storeData(ObjectBox objectBox,String morningQuantity,String eveningQuantity,{bool morning = false, bool evening = false}){
  DateTime now = DateTime.now();
  String formattedDate = DateFormat('dd-MMM-yyyy').format(now);
  Milk? storedMilk = objectBox.getMilkByDate(formattedDate);
  Milk milk = storedMilk ?? Milk(0, 0, "");
  milk.date = formattedDate;
  try{
    if(morning){
      milk.morningMilk = num.tryParse(morningQuantity)??0;
    }
    if(evening){
      milk.eveningMilk = num.tryParse(eveningQuantity)??0;
    }
    objectBox.addData(milk);
    Get.snackbar("Success", "Data is stored");
  }
  catch (e){
    throw Exception("Error : ${e.toString()}");
  }
}
String date(){
  DateTime now = DateTime.now();
  String formattedDate = DateFormat('dd-MMM-yyyy').format(now);
  return formattedDate;
}


}