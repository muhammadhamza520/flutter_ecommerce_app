import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/screens/ProductDetailScreen.dart';

class GridTilesProducts extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String slug;
  final String? price;
  final bool fromSubProducts;

  const GridTilesProducts({
    Key? key,
    required this.name,
    required this.imageUrl,
    required this.slug,
    this.price,
    this.fromSubProducts = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _navigateToProductDetail(context),
      borderRadius: BorderRadius.circular(8.0),
      child: Container(
        padding: const EdgeInsets.only(top: 5),
        child: Card(
          color: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          elevation: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(
                flex: 3,
                child: _buildProductImage(),
              ),
              Expanded(
                flex: 1,
                child: _buildProductName(),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 10,
                    right: 10,
                    bottom: 10
                ),
                child: _buildProductPrice(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToProductDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(
          slug: "products/$slug/",
        ),
      ),
    );
  }

  Widget _buildProductImage() {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                    loadingProgress.expectedTotalBytes!
                    : null,
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[200],
              child: const Icon(
                Icons.image_not_supported,
                color: Colors.grey,
                size: 50,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProductName() {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Text(
        _truncateName(name, 40),
        textAlign: TextAlign.left,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Color(0xFF444444),
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.3,
        ),
      ),
    );
  }

  Widget _buildProductPrice() {
    final bool isPriceAvailable = price != null && price!.isNotEmpty;

    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        "৳ ${isPriceAvailable ? price! : 'Unavailable'}",
        style: TextStyle(
          color: isPriceAvailable
              ? const Color(0xFFf67426)
              : const Color(0xFF999999),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _truncateName(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }
}

// Alternative implementation with better responsiveness
class ResponsiveGridTilesProducts extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String slug;
  final String? price;
  final bool fromSubProducts;
  final VoidCallback? onTap;

  const ResponsiveGridTilesProducts({
    Key? key,
    required this.name,
    required this.imageUrl,
    required this.slug,
    this.price,
    this.fromSubProducts = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmall = constraints.maxWidth < 160;

        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          elevation: 2,
          shadowColor: Colors.black.withOpacity(0.1),
          child: InkWell(
            onTap: onTap ?? () => _navigateToProductDetail(context),
            borderRadius: BorderRadius.circular(12.0),
            child: Container(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: isSmall ? 2 : 3,
                    child: _buildResponsiveImage(),
                  ),
                  const SizedBox(height: 8),
                  _buildResponsiveName(isSmall),
                  const SizedBox(height: 4),
                  _buildResponsivePrice(isSmall),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _navigateToProductDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(
          slug: "products/$slug/",
        ),
      ),
    );
  }

  Widget _buildResponsiveImage() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: Colors.grey[50],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                      : null,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[100],
              child: const Center(
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: Colors.grey,
                  size: 30,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildResponsiveName(bool isSmall) {
    return Text(
      name,
      maxLines: isSmall ? 1 : 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: const Color(0xFF333333),
        fontSize: isSmall ? 12 : 14,
        fontWeight: FontWeight.w500,
        height: 1.2,
      ),
    );
  }

  Widget _buildResponsivePrice(bool isSmall) {
    final bool isPriceAvailable = price != null && price!.isNotEmpty;

    return Text(
      "৳${isPriceAvailable ? price! : 'N/A'}",
      style: TextStyle(
        color: isPriceAvailable
            ? const Color(0xFFf67426)
            : Colors.grey,
        fontSize: isSmall ? 13 : 15,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}