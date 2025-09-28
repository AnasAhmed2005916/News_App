import 'package:flutter/material.dart';
import 'package:news_app_ui_setup/models/category_model.dart';
import 'package:news_app_ui_setup/screens/category_screen.dart';

class CategoryCard extends StatelessWidget {
  CategoryComponents obj;
  CategoryCard(this.obj);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) {
            return CategoryScreen(
              category: obj.text,
            );
          }),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        height: 150,
        width: 200,
        decoration: BoxDecoration(
          image:
              DecorationImage(image: AssetImage(obj.image), fit: BoxFit.fill),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
            child: Text(
          obj.text,
          style: TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        )),
      ),
    );
  }
}
