import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/common_widget/CircularProgress.dart';
import 'package:flutter_ecommerce_app/common_widget/GridTilesCategory.dart';
import 'package:flutter_ecommerce_app/models/ShopModel.dart';
import 'package:flutter_ecommerce_app/utils/Urls.dart';
import 'package:http/http.dart' as http;

ShopModel? shopModel;

class ShopHomePage extends StatefulWidget {
  final String slug;
  final bool isSubList;

  const ShopHomePage({
    super.key,
    required this.slug,
    this.isSubList = false,
  });

  @override
  State<ShopHomePage> createState() => _ShopHomePageState();
}

class _ShopHomePageState extends State<ShopHomePage> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ShopModel>(
      future: getCategoryList(widget.slug, widget.isSubList),
      builder: (context, snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.none:
          case ConnectionState.waiting:
            return CircularProgress();
          default:
            if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else if (snapshot.hasData) {
              return createListView(context, snapshot.data!);
            } else {
              return const Text("No shops found");
            }
        }
      },
    );
  }
}

Widget createListView(BuildContext context, ShopModel values) {
  final List<Data> results = values.data ?? [];
  return GridView.count(
    crossAxisCount: 3,
    padding: const EdgeInsets.all(1.0),
    childAspectRatio: 8.0 / 9.0,
    children: List.generate(results.length, (index) {
      return GridTile(
        child: GridTilesCategory(
          name: results[index].shopName ?? "Unknown Shop",
          imageUrl: results[index].shopImage ?? "",
          slug: results[index].slug ?? "",
        ),
      );
    }),
  );
}

Future<ShopModel> getCategoryList(String slug, bool isSubList) async {
  if (isSubList) {
    shopModel = null;
  }

  if (shopModel == null) {
    final response = await http.get(Uri.parse(Urls.ROOT_URL + slug));
    int statusCode = response.statusCode;
    var body = json.decode(response.body);
    log('$body');

    if (statusCode == 200) {
      shopModel = ShopModel.fromJson(body);
      return shopModel!;
    } else {
      throw Exception("Failed to load shops: $statusCode");
    }
  } else {
    return shopModel!;
  }
}
