import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/common_widget/AppBarWidget.dart';
import 'package:flutter_ecommerce_app/components/BrandHomePage.dart';
import 'package:flutter_ecommerce_app/components/CategorySlider.dart';
import 'package:flutter_ecommerce_app/common_widget/BottomNavBarWidget.dart';
import 'package:flutter_ecommerce_app/common_widget/SearchWidget.dart';
import 'package:flutter_ecommerce_app/components/ShopHomePage.dart';

class SubCategoryScreen extends StatelessWidget {
  final String slug;

  const SubCategoryScreen({
    super.key,
    required this.slug,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: appBarWidget(context),
        ),
        body: SafeArea(
          child: Column(
            children: <Widget>[
              SearchWidget(),
              const SizedBox(
                height: 10,
                child: ColoredBox(color: Color(0xFFf5f6f7)),
              ),
              const PreferredSize(
                preferredSize: Size.fromHeight(50.0),
                child: TabBar(
                  labelColor: Colors.black,
                  tabs: [
                    Tab(text: 'Sub Categories'),
                    Tab(text: 'Brands'),
                    Tab(text: 'Shops'),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
                child: ColoredBox(color: Color(0xFFf5f6f7)),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    Container(
                      color: Colors.white24,
                      child: CategoryPage(
                        slug: 'categories/?parent=$slug',
                        isSubList: true,
                      ),
                    ),
                    Container(
                      color: Colors.white24,
                      child: BrandHomePage(
                        slug: 'brands/?limit=20&page=1&category=$slug',
                        isSubList: true,
                      ),
                    ),
                    Container(
                      color: Colors.white24,
                      child: ShopHomePage(
                        slug: 'category/shops/$slug/?page=1&limit=15',
                        isSubList: true,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavBarWidget(),
      ),
    );
  }
}
