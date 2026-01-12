import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/menu_model.dart';

class EditMenuPage extends StatefulWidget {
  final MenuModel? menu;
  final int? index;

  const EditMenuPage({super.key, this.menu, this.index});

  @override
  State<EditMenuPage> createState() => _EditMenuPageState();
}

class _EditMenuPageState extends State<EditMenuPage> {
  final nameC = TextEditingController();
  final priceC = TextEditingController();
  final categoryC = TextEditingController();
  final imageC = TextEditingController();

  late Box<MenuModel> menuBox;

  @override
  void initState() {
    super.initState();
    menuBox = Hive.box<MenuModel>('menuBox');
    if (widget.menu != null) {
      nameC.text = widget.menu!.name;
      priceC.text = widget.menu!.price.toString();
      categoryC.text = widget.menu!.category;
      imageC.text = widget.menu!.image;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.menu == null ? "Tambah Menu" : "Edit Menu")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameC, decoration: const InputDecoration(labelText: "Nama Menu")),
            TextField(controller: priceC, decoration: const InputDecoration(labelText: "Harga"), keyboardType: TextInputType.number),
            TextField(controller: categoryC, decoration: const InputDecoration(labelText: "Kategori")),
            TextField(controller: imageC, decoration: const InputDecoration(labelText: "Nama file gambar")),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final menu = MenuModel(
                  name: nameC.text,
                  price: int.tryParse(priceC.text) ?? 0,
                  category: categoryC.text,
                  image: imageC.text,
                );
                if (widget.menu == null) {
                  menuBox.add(menu);
                } else {
                  menuBox.putAt(widget.index!, menu);
                }
                Navigator.pop(context);
              },
              child: Text(widget.menu == null ? "Tambah" : "Update"),
            )
          ],
        ),
      ),
    );
  }
}
