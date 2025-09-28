import 'package:flutter/material.dart';
import 'package:news_app_ui_setup/models/category_model.dart';
import 'package:news_app_ui_setup/widgets/News_List_View_Builder.dart';
import 'package:news_app_ui_setup/widgets/category_card.dart';
import 'package:news_app_ui_setup/widgets/news_list_view.dart';

class HomeScreen extends StatelessWidget {
  final List<CategoryComponents> categories = [
    CategoryComponents(image: 'health.avif', text: 'health'),
    CategoryComponents(image: 'science.avif', text: 'science'),
    CategoryComponents(image: 'pexels-fabtruji-54567.jpg', text: 'sports'),
    CategoryComponents(image: 'technology.jpg', text: 'technology'),
    CategoryComponents(image: 'entertainment.jpg', text: 'entertainment'),
    CategoryComponents(image: 'business.jpg', text: 'business'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          centerTitle: true,
          elevation: 0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'News ',
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
              Text(
                'Cloud',
                style: TextStyle(
                    color: Colors.amberAccent, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        body: CustomScrollView(
          slivers: [
            // جزء الكاتيجوري
            SliverToBoxAdapter(
              child: SizedBox(
                height: 180,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: BouncingScrollPhysics(), // الأفقى هيفضل Scroll
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return CategoryCard(categories[index]);
                  },
                ),
              ),
            ),

            // مسافة
            SliverToBoxAdapter(
              child: SizedBox(height: 32),
            ),

            // الأخبار
            NewsListViewBuilder(
              category: 'general',
            ),
          ],
        ));
  }
}


// 17fab38d90eb42e0b99f8713b260a63a