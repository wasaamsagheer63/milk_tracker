import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:milk_tracker/database/objectbox.dart';
import 'package:milk_tracker/widget_components/display_chip.dart';

import '../models/milk.dart';
import '../view_models/history_view_model.dart';

class HistoryView extends GetView<HistoryViewModel> {
  final ObjectBox objectBox;
  final DisplayChip displayChip = DisplayChip();
  HistoryView({super.key,required this.objectBox});

  @override
  Widget build(BuildContext context) {
    return Obx(() =>Container(
      height: MediaQuery.of(context).size.height,
      width:  MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color:Color.fromRGBO(23, 23, 41, 0.8),
      ),
      child: Column(
        children: [
          Row(
            spacing: 18,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              displayChip.filterChip("All Time"),
              displayChip.filterChip("This Week"),
              displayChip.filterChip("This Month"),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                color:Color.fromRGBO(33, 23, 30, 0.6019607843137255)
              ),
            ),
          ),
          SizedBox(
            height: 360,
            child: ListView.builder(
                itemCount: controller.milkHistory.length,
                itemBuilder: (context,index){
                  Milk record = controller.milkHistory[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 2),
                child: Card(
                  color:Color.fromRGBO(37, 31, 34, 0.4039215686274509),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      spacing: 8,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                          Text(record.date,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16),),
                          SizedBox(
                            height: 35,
                            child: Chip(label: Text("Complete",style: TextStyle(color: Colors.white,fontSize: 12),),
                            backgroundColor: Color.fromRGBO(10, 197, 4, 0.9490196078431372),
                            labelPadding: EdgeInsets.fromLTRB(2, 0, 2, 0),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(60)),
                            side: BorderSide(color: Color.fromRGBO(10, 197, 4, 0.9490196078431372)),),
                          )
                        ],),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                displayChip.chip(record.morningMilk.toString(),"Morning"),
                                displayChip.chip(record.eveningMilk.toString(),"Evening"),
                              ],
                            ),
                            Row(
                              children: [
                               displayChip.chip("${record.morningMilk+record.eveningMilk}", "Total Milk"),
                               displayChip.chip("1200", "Cost"),

                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          )

        ],
      ),
    ));
  }
}
