import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/common_widget/AppBarWidget.dart';
import 'package:flutter_ecommerce_app/common_widget/CircularProgress.dart';
import 'package:flutter_ecommerce_app/common_widget/GridTilesCategory.dart';
import 'package:flutter_ecommerce_app/common_widget/GridTilesProducts.dart';
import 'package:flutter_ecommerce_app/models/ProductsModel.dart';
import 'package:flutter_ecommerce_app/utils/Urls.dart';
import 'package:http/http.dart';

class ProductsScreen extends StatefulWidget {
  final String name;
  final String slug;

  const ProductsScreen({Key? key, required this.name, required this.slug})
      : super(key: key);

  @override
  _ProductsScreenState createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: appBarWidget(context),
        ),
      body: Container(
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: ProductListWidget(
          slug: widget.slug,
        ),
      ),
    );
  }
}

class ProductListWidget extends StatelessWidget {
  final String slug;

  const ProductListWidget({Key? key, required this.slug}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getProductList(slug, false),
      builder: (context, AsyncSnapshot snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.none:
          case ConnectionState.waiting:
            return CircularProgress();
          default:
            if (snapshot.hasError)
              return Text('Error: ${snapshot.error}');
            else
              return createListView(context, snapshot);
        }
      },
    );
  }
}

ProductsModels? products; // Made nullable

Future<ProductsModels?> getProductList(String slug, bool isSubList) async {
  if (isSubList) {
    products = null;
  }
  if (products == null) {
    try {
      Response response;
      response = await get(Uri.parse(Urls.ROOT_URL + slug)); // Fixed ROOT_URL and added Uri.parse
      int statusCode = response.statusCode;
      final body = json.decode(response.body);
      if (statusCode == 200) {
        products = ProductsModels.fromJson(body);
        return products;
      } else {
        return products = ProductsModels();
      }
    } catch (e) {
      print('Error fetching products: $e');
      return ProductsModels();
    }
  } else {
    return products;
  }
}

Widget createListView(BuildContext context, AsyncSnapshot snapshot) {
  ProductsModels values = snapshot.data;

  // Add null check for results
  if (values.results == null || values.results!.isEmpty) {
    return const Center(child: Text('No products available'));
  }

  List<Results> results = values.results!;

  return GridView.count(
    crossAxisCount: 2,
    // physics: NeverScrollableScrollPhysics(),
    padding: const EdgeInsets.all(1.0),
    childAspectRatio: 8.0 / 12.0,
    children: List<Widget>.generate(results.length, (index) {
      return GridTile(
        child: GridTilesProducts(
          name: results[index].name ?? '',
          imageUrl: (results[index].imageUrls != null && results[index].imageUrls!.isNotEmpty)
              ? results[index].imageUrls![0]
              : '',
          slug: results[index].slug ?? '',
          price: results[index].maxPrice,
        ),
      );
    }),
  );
}