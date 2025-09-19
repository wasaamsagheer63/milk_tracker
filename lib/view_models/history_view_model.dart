import 'dart:io';

import 'package:csv/csv.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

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
  try{
     objectBox.getAllRecord().listen((records){
      milkHistory.assignAll(records);
    });
  }
      catch (e){
    throw Exception(e.toString());
      }
}
Future<void> convertToCSV()async{
  if(await Permission.manageExternalStorage.request().isDenied){
    Get.snackbar("Error", "Storage Permission is denied");
    return;
  }
  else{
    List<Milk> records = [];
    records = await objectBox.getAllRecordAtOnce();
    List<List<dynamic>> rows = [];
    rows.add(["ID","Date","Morning_Qty","Evening_Qty","Total_Qty","Total_Price"]);
    for(Milk entry in records){
      rows.add([entry.id,entry.date,entry.morningMilk,entry.eveningMilk,
        entry.morningMilk+entry.eveningMilk,
        (entry.morningMilk+entry.eveningMilk)*entry.pricePerLiter]);
    }
    String csvData = const ListToCsvConverter().convert(rows);

    Directory? directory;
    if(Platform.isAndroid){
      directory = Directory("/storage/emulated/0/Download");
    }
    else{
      directory = await getApplicationDocumentsDirectory();
    }
    String filePath = "${directory.path}/milk_record_of_${DateFormat("MMM-yyyy").format(DateTime.now())}.csv";


    File file = File(filePath);
    await file.writeAsString(csvData);
    Get.snackbar("Success", "CSV File is downloaded");
  }
}

}