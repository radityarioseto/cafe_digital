import 'package:hive/hive.dart';

part 'menu_model.g.dart';

@HiveType(typeId: 0)
class MenuModel extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int price;

  @HiveField(2)
  String category;

  @HiveField(3)
  String image;

  MenuModel({
    required this.name,
    required this.price,
    required this.category,
    required this.image,
  });
}
