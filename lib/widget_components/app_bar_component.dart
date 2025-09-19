import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:milk_tracker/database/objectbox.dart';
import 'package:milk_tracker/view_models/history_view_model.dart';
import 'package:milk_tracker/view_models/home_page_view_model.dart';

class AppBarComponent{
  PreferredSizeWidget appBarComponent(BuildContext context,ObjectBox objectBox,{bool history = false}){
    final HistoryViewModel controller = HistoryViewModel(objectBox: objectBox) ;
    final HomePageViewModel homePageViewModel = Get.find() ;
    return AppBar(
      backgroundColor: Color.fromARGB(200, 7, 7, 16),
      leadingWidth: MediaQuery.of(context).size.width,
      toolbarHeight:140,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 10,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("MilkTracker Pro",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w900,color: Color.fromARGB(
                    199, 147, 147, 244)),),

              Row(
                spacing: 3,
          children: [
            history?InkWell(
              onTap: (){
                controller.convertToCSV();
              },
              child: CircleAvatar(
                            backgroundColor: Color.fromRGBO(33, 23, 30, 0.96),
                            radius: 20,
                            child: Icon(Icons.download,size:20,color: Colors.white,),
                          ),
            ):SizedBox.shrink(),
            CircleAvatar(
                  backgroundColor:Color.fromARGB(200, 39, 96, 195) ,
                  child:Icon(Icons.person,color: Colors.white,),
                )])
              ],
            ),
            Container(
              width:MediaQuery.of(context).size.width*0.9,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Color.fromRGBO(20, 20, 20, 0.18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  spacing: 12,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                  Obx(() => Column(
              children: [Text("${homePageViewModel.totalAmount.value} Rs",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w900),)
              ,Text("MONTHLY COST",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 11),),],
              )), Obx(() => Column(
                      children: [Text("${homePageViewModel.totalMilk.value}L",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w900),)
                        ,Text("Total Milk",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 11),),],
                    )),
              Container(
              decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Color.fromRGBO(230, 142, 7
              , 0.2),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 5, 50, 5),
                        child: Row(
                          spacing: 5,
                          children: [Icon(Icons.cloud_queue,color:Color.fromARGB(
                              200, 244, 148, 4) ,size: 14,),
                           Text("${homePageViewModel.allDataOfMonth.length} days",style: TextStyle(color:Color.fromARGB(
                                200, 244, 148, 4),fontSize: 12 ,fontWeight: FontWeight.bold),)],
                        ),
                      ),
                    )
                  ],
                ),
              ),

            )
          ],
        ),
      ),

    );
  }
}