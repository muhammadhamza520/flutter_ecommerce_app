import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/common_widget/AppBarWidget.dart';
import 'package:flutter_ecommerce_app/common_widget/CircularProgress.dart';
import 'package:flutter_ecommerce_app/models/ProductDetails.dart';
import 'package:flutter_ecommerce_app/utils/Urls.dart';
import 'package:http/http.dart';

ProductDetails? productDetails; // Made nullable

class ProductDetailScreen extends StatefulWidget {
  final String slug; // Added final and removed @required

  const ProductDetailScreen({Key? key, required this.slug}) : super(key: key);

  @override
  _ProductDetailScreenState createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFfafafa),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: appBarWidget(context),
      ),
      body: FutureBuilder(
        future: getDetailData(widget.slug),
        builder: (context, AsyncSnapshot snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.none:
            case ConnectionState.waiting:
              return CircularProgress();
            default:
              if (snapshot.hasError)
                return Text('Error: ${snapshot.error}');
              else
                return createDetailView(context, snapshot);
          }
        },
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 10),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.favorite_border,
            color: Color(0xFF5e5e5e),
          ),
          const Spacer(),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFFfef2f2),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomLeft: Radius.circular(10)
                ),
                side: BorderSide(color: Color(0xFFfef2f2)),
              ),
            ),
            onPressed: () {},
            child: Container(
              padding: const EdgeInsets.only(left: 5, right: 5, top: 15, bottom: 15),
              child: Text(
                "Add to cart".toUpperCase(),
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFff665e)
                ),
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFFff665e),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                    topRight: Radius.circular(10),
                    bottomRight: Radius.circular(10)
                ),
                side: BorderSide(color: Color(0xFFff665e)),
              ),
            ),
            onPressed: () {},
            child: Container(
              padding: const EdgeInsets.only(left: 5, right: 5, top: 15, bottom: 15),
              child: Text(
                "available at shops".toUpperCase(),
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFFFFFFF)
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget createDetailView(BuildContext context, AsyncSnapshot snapshot) {
  ProductDetails values = snapshot.data;
  return DetailScreen(
    productDetails: values,
  );
}

class DetailScreen extends StatefulWidget {
  final ProductDetails? productDetails; // Made nullable and added final

  const DetailScreen({Key? key, this.productDetails}) : super(key: key);

  @override
  _DetailScreenState createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    // Add null check
    if (widget.productDetails?.data?.productVariants == null ||
        widget.productDetails!.data!.productVariants!.isEmpty) {
      return const Center(child: Text('No product data available'));
    }

    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          Image.network(
            widget.productDetails!.data!.productVariants![0].productImages![0],
            fit: BoxFit.fill,
            loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                      : null,
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.only(left: 15, right: 15, top: 20, bottom: 20),
            color: const Color(0xFFFFFFFF),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  "SKU".toUpperCase(),
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF565656)
                  ),
                ),
                Text(
                  widget.productDetails!.data!.productVariants![0].sku ?? '',
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFfd0100)
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF999999),
                )
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.only(left: 15, right: 15, top: 20, bottom: 20),
            color: const Color(0xFFFFFFFF),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  "Price".toUpperCase(),
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF565656)
                  ),
                ),
                Text(
                  "৳ ${(widget.productDetails!.data!.productVariants![0].maxPrice != null) ? widget.productDetails!.data!.productVariants![0].maxPrice : "Unavailable"}"
                      .toUpperCase(),
                  style: TextStyle(
                      color: (widget.productDetails!.data!.productVariants![0].maxPrice != null)
                          ? const Color(0xFFf67426)
                          : const Color(0xFF0dc2cd),
                      fontFamily: 'Roboto-Light.ttf',
                      fontSize: 20,
                      fontWeight: FontWeight.w500
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            alignment: Alignment.topLeft,
            width: double.infinity,
            padding: const EdgeInsets.only(left: 15, right: 15, top: 20, bottom: 20),
            color: const Color(0xFFFFFFFF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  "Description",
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF565656)
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  "${widget.productDetails!.data!.productVariants![0].productDescription ?? ''}",
                  textAlign: TextAlign.justify,
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF4c4c4c)
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            alignment: Alignment.topLeft,
            width: double.infinity,
            padding: const EdgeInsets.only(left: 15, right: 15, top: 20, bottom: 20),
            color: const Color(0xFFFFFFFF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  "Specification",
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF565656)
                  ),
                ),
                const SizedBox(height: 15),
                Column(
                  children: generateProductSpecification(context),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  List<Widget> generateProductSpecification(BuildContext context) {
    List<Widget> list = [];

    // Add null check
    if (widget.productDetails?.data?.productSpecifications == null) {
      return list;
    }

    widget.productDetails!.data!.productSpecifications!.forEach((specification) {
      Widget element = Container(
        height: 30,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              specification.specificationName ?? '',
              textAlign: TextAlign.left,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF444444)
              ),
            ),
            Text(
              specification.specificationValue ?? '',
              textAlign: TextAlign.left,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF212121)
              ),
            ),
          ],
        ),
      );
      list.add(element);
    });
    return list;
  }
}

Future<ProductDetails?> getDetailData(String slug) async {
  try {
    Response response = await get(Uri.parse(Urls.ROOT_URL + slug));
    int statusCode = response.statusCode;
    final body = json.decode(response.body);

    if (statusCode == 200) {
      productDetails = ProductDetails.fromJson(body);
      return productDetails;
    } else {
      return ProductDetails();
    }
  } catch (e) {
    print('Error fetching product details: $e');
    return ProductDetails();
  }
}