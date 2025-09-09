import 'package:objectbox/objectbox.dart';

@Entity()
class Milk{
@Id()
  int id = 0;
  num morningMilk = 0;
  num eveningMilk = 0;
  String date;

Milk(this.morningMilk, this.eveningMilk, this.date);
}