import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:milk_tracker/database/objectbox.dart';
import 'package:milk_tracker/models/milk.dart';

import 'buttons.dart';

class DialogBoxComponent{
  TextEditingController morningPriceController = TextEditingController();
  TextEditingController eveningPriceController = TextEditingController();
  Buttons buttons = Buttons();
  Future entryDialog(BuildContext context,String dayTime,ObjectBox objectBox, {bool morning = false, bool evening = false}){
   Milk milk = Milk(0, 0, "");

    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          backgroundColor:Color.fromRGBO(
            66,
            67,
            66,
            0.8790196078431372,
          ) ,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              spacing: 10,
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 30,),
                CircleAvatar(
                  backgroundColor: Color.fromRGBO(
                    10,
                    197,
                    4,
                    0.9490196078431372,
                  ),
                  child: Icon(Icons.inventory_2_rounded, color: Colors.white),
                ),
                const SizedBox(height: 10,),

                Text(
                  dayTime,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "Quantity (Liters)",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                SizedBox(
                  child: TextField(
                    controller:morning?morningPriceController:evening?eveningPriceController:null,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelStyle: TextStyle(color: Colors.white),
                      filled: true,
                      fillColor: Color.fromRGBO(
                        48,
                        49,
                        58,
                        0.9490196078431372,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(33, 34, 33, 0.9490196078431372),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  width: 250,
                  child: Column(
                    children: [
                      const SizedBox(height: 10,),
                      Text(
                        "Rs 0.00",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color.fromRGBO(
                            10,
                            197,
                            4,
                            0.9490196078431372,
                          ),
                        ),
                      ),
                      Text(
                        "Cost",
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                      const SizedBox(height: 10,),

                    ],
                  ),
                ),
                buttons.button("Save Entry",(){
                  DateTime now = DateTime.now();
                  String formattedDate = DateFormat('dd-MMM-yyyy').format(now);
                  milk.date = formattedDate;
                  if(morning){
                    milk.morningMilk = num.tryParse(morningPriceController.text)??0;
                    objectBox.addData(milk);
                    Get.snackbar("Success", "Data is stored");
                    Get.back();
                  }
                  if(evening){
                    milk.eveningMilk = num.tryParse(eveningPriceController.text)??0;
                     objectBox.addData(milk);
                    Get.snackbar("Success", "Data is stored");
                    Get.back();
                  }

                },save : true),

                buttons.button("Cancel",(){
                Get.back();
                },cancel : true),
                const SizedBox(height: 10,),


              ],
            ),
          ),
        );
      },
    );
  }
}