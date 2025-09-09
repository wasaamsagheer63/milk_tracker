import 'package:objectbox/objectbox.dart';
import 'package:path_provider/path_provider.dart';

import '../models/milk.dart';
import '../objectbox.g.dart';

class ObjectBox{
  late final Store store;
  late final Box<Milk> milk;

  ObjectBox._create(this.store){
    milk = Box<Milk>(store);
  }

  static Future<ObjectBox> create()async{
    final dir = await getApplicationDocumentsDirectory();
    final store = await openStore(directory:'${dir.path}/milk');
    return ObjectBox._create(store);
  }
  int addData(Milk milkRecord){
    return milk.put(milkRecord);
  }
  void deleteObject(Milk milkRecord){
    milk.remove(milkRecord.id);
  }

  List<Milk> getAllRecord(){
    List<Milk> allRecord=milk.query().build().find();
    return allRecord;
  }


}