import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/models/CategoryModel.dart';
import 'package:flutter_ecommerce_app/common_widget/CircularProgress.dart';
import 'package:flutter_ecommerce_app/common_widget/GridTilesCategory.dart';
import 'package:flutter_ecommerce_app/utils/Urls.dart';
import 'package:http/http.dart' as http;

List<CategoryModel>? categories;

class CategoryPage extends StatefulWidget {
  final String slug;
  final bool isSubList;

  const CategoryPage({
    super.key,
    required this.slug,
    this.isSubList = false,
  });

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CategoryModel>>(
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
              return createListView(context, snapshot.data!, widget.isSubList);
            } else {
              return const Text("No categories found");
            }
        }
      },
    );
  }
}

Widget createListView(
    BuildContext context,
    List<CategoryModel> values,
    bool isSubList,
    ) {
  return GridView.count(
    crossAxisCount: 3,
    padding: const EdgeInsets.all(1.0),
    childAspectRatio: 8.0 / 9.0,
    children: List.generate(values.length, (index) {
      return GridTile(
        child: GridTilesCategory(
          name: values[index].name ?? "Unknown",
          imageUrl: values[index].imageUrl ?? "",
          slug: values[index].slug ?? "",
          fromSubProducts: isSubList,
        ),
      );
    }),
  );
}

Future<List<CategoryModel>> getCategoryList(String slug, bool isSubList) async {
  if (isSubList) {
    categories = null;
  }
  if (categories == null) {
    final response = await http.get(Uri.parse(Urls.ROOT_URL + slug));
    int statusCode = response.statusCode;
    final body = json.decode(response.body);

    if (statusCode == 200) {
      categories = (body as List)
          .map((i) => CategoryModel.fromJson(i))
          .toList();
      return categories!;
    } else {
      throw Exception("Failed to load categories: $statusCode");
    }
  } else {
    return categories!;
  }
}
