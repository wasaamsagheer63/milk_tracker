import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:milk_tracker/database/objectbox.dart';

import '../models/milk.dart';

class HomePageViewModel extends GetxController{
  RxInt currentIndex = 0.obs;
  RxBool download = false.obs;
  final ObjectBox objectBox;
  List<Milk> allDataOfMonth = [];
  List<Milk> allData = [];
  RxDouble totalAmount = 0.0.obs;
  RxDouble totalMilk = 0.0.obs;

  HomePageViewModel({required this.objectBox});
  void showDownloadIcon(){
    download.value = true;
  }
  @override
  void onInit(){
    super.onInit();
    totalPrice();
  }

  Future<void> totalPrice()async{
    try {
      totalAmount.value = 0.0;
      totalMilk.value = 0.0;
      allData = [];
      allDataOfMonth = [];
      print("it should be zero ${totalAmount.value}");
      print("i am called");
      DateTime currentDate = DateTime.now();
      int month = currentDate.month;
      print(month);
      await objectBox.getAllRecord().listen((data){
        allData.assignAll(data);
      });
      print("First entry of data : ${allData[0].pricePerLiter}");
      for(var data in allData){
        print("1. ${data.id}");
        List<String> dateComponents = data.date!.split('-');
        String monthName = dateComponents[1];
        if (month == getMonthNumber(monthName)) {
          print("current month: ${month}");
          print("Fetched month: ${getMonthNumber(monthName)}");
          allDataOfMonth.add(data);
          print("Data : ${data.pricePerLiter}");
        }
      }

      for (var Amount in allDataOfMonth) {
        totalAmount.value = totalAmount.value +
            (Amount.pricePerLiter * (Amount.morningMilk + Amount.eveningMilk));
        totalMilk.value = totalMilk.value + (Amount.morningMilk + Amount.eveningMilk);
        print("Total price: ${totalAmount.value}");
      }
    }
    catch (e){
      print("error");
      throw Exception("Error 32:${e.toString()}");
    }


  }
  int getMonthNumber(String month){
    int number = 0;
    month == "Jan" ? number = 1:
    month == "Feb" ? number = 2:
    month == "Mar" ? number = 3:
    month == "Apr" ? number = 4:
    month == "May" ? number = 5:
    month == "Jun" ? number = 6:
    month == "Jul" ? number = 7:
    month == "Aug" ? number = 8:
    month == "Sep" ? number = 9:
    month == "Oct" ? number = 10:
    month == "Nov" ? number = 11:
    month == "Dec" ? number = 12:
    0;
    return number;
  }


}