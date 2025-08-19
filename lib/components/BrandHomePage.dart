import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/common_widget/CircularProgress.dart';
import 'package:flutter_ecommerce_app/common_widget/GridTilesCategory.dart';
import 'package:flutter_ecommerce_app/utils/Urls.dart';
import 'package:http/http.dart' as http;

import '../models/BrandModel.dart';

BrandModel? brandModel;

class BrandHomePage extends StatefulWidget {
  final String slug;
  final bool isSubList;

  const BrandHomePage({
    super.key,
    required this.slug,
    this.isSubList = false,
  });

  @override
  _BrandHomePageState createState() => _BrandHomePageState();
}

class _BrandHomePageState extends State<BrandHomePage> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<BrandModel>(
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
              return const Text("No data found");
            }
        }
      },
    );
  }
}

Widget createListView(BuildContext context, BrandModel values) {
  List<Brand> results = values.results;

  return GridView.count(
    crossAxisCount: 3,
    padding: const EdgeInsets.all(1.0),
    childAspectRatio: 8.0 / 9.0,
    children: List<Widget>.generate(results.length, (index) {
      return GridTile(
        child: GridTilesCategory(
          name: results[index].displayName,
          imageUrl: results[index].imageUrl ?? "",
          slug: results[index].slug ?? "",
        ),
      );
    }),
  );
}

Future<BrandModel> getCategoryList(String slug, bool isSubList) async {
  if (brandModel == null) {
    final response = await http.get(Uri.parse(Urls.ROOT_URL + slug));
    final statusCode = response.statusCode;
    final body = json.decode(response.body);
    log('$body');

    if (statusCode == 200) {
      brandModel = BrandModel.fromJson(body);
      return brandModel!;
    } else {
      throw Exception("Failed to load data: $statusCode");
    }
  } else {
    return brandModel!;
  }
}
