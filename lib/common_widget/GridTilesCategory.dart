import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/screens/ProductsScreen.dart';
import 'package:flutter_ecommerce_app/screens/SubCategoryScreen.dart';

class GridTilesCategory extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String slug;
  final bool fromSubProducts;

  const GridTilesCategory({
    Key? key,
    required this.name,
    required this.imageUrl,
    required this.slug,
    this.fromSubProducts = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.0),
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.1),
      child: InkWell(
        onTap: () => _handleNavigation(context),
        borderRadius: BorderRadius.circular(12.0),
        child: Container(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Expanded(
                flex: 3,
                child: _buildCategoryImage(),
              ),
              const SizedBox(height: 8),
              Expanded(
                flex: 1,
                child: _buildCategoryName(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleNavigation(BuildContext context) {
    if (fromSubProducts) {
      debugPrint('Navigating to products with slug: $slug');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProductsScreen(
            slug: "products/?page=1&limit=12&category=$slug",
            name: name,
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SubCategoryScreen(
            slug: slug,
          ),
        ),
      );
    }
  }

  Widget _buildCategoryImage() {
    return Container(
      constraints: const BoxConstraints(
        maxWidth: 80,
        maxHeight: 80,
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
                width: 24,
                height: 24,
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
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: const Center(
                child: Icon(
                  Icons.category_outlined,
                  color: Colors.grey,
                  size: 32,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCategoryName() {
    return Text(
      name,
      textAlign: TextAlign.center,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: Color(0xFF333333),
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.2,
      ),
    );
  }
}

// Enhanced version with more features
class EnhancedGridTilesCategory extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String slug;
  final bool fromSubProducts;
  final int? productCount;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? textColor;

  const EnhancedGridTilesCategory({
    Key? key,
    required this.name,
    required this.imageUrl,
    required this.slug,
    this.fromSubProducts = false,
    this.productCount,
    this.onTap,
    this.backgroundColor,
    this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmall = constraints.maxWidth < 120;

        return Material(
          color: backgroundColor ?? Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          elevation: 3,
          shadowColor: Colors.black.withOpacity(0.08),
          child: InkWell(
            onTap: onTap ?? () => _handleNavigation(context),
            borderRadius: BorderRadius.circular(16.0),
            child: Container(
              padding: EdgeInsets.all(isSmall ? 8.0 : 12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    flex: isSmall ? 2 : 3,
                    child: _buildResponsiveImage(isSmall),
                  ),
                  SizedBox(height: isSmall ? 6 : 8),
                  Expanded(
                    flex: 1,
                    child: _buildResponsiveName(isSmall),
                  ),
                  if (productCount != null) ...[
                    const SizedBox(height: 4),
                    _buildProductCount(isSmall),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _handleNavigation(BuildContext context) {
    if (fromSubProducts) {
      debugPrint('Navigating to products with slug: $slug');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProductsScreen(
            slug: "products/?page=1&limit=12&category=$slug",
            name: name,
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SubCategoryScreen(
            slug: slug,
          ),
        ),
      );
    }
  }

  Widget _buildResponsiveImage(bool isSmall) {
    final imageSize = isSmall ? 60.0 : 80.0;

    return Container(
      constraints: BoxConstraints(
        maxWidth: imageSize,
        maxHeight: imageSize,
      ),
      child: Hero(
        tag: 'category_image_$slug',
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12.0),
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Theme.of(context).primaryColor,
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Center(
                  child: Icon(
                    Icons.category_rounded,
                    color: Colors.grey[400],
                    size: isSmall ? 24 : 32,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildResponsiveName(bool isSmall) {
    return Text(
      name,
      textAlign: TextAlign.center,
      maxLines: isSmall ? 1 : 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: textColor ?? const Color(0xFF333333),
        fontSize: isSmall ? 11 : 12,
        fontWeight: FontWeight.w600,
        height: 1.2,
      ),
    );
  }

  Widget _buildProductCount(bool isSmall) {
    return Text(
      '$productCount items',
      style: TextStyle(
        color: Colors.grey[600],
        fontSize: isSmall ? 9 : 10,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}

// Usage example with custom styling
class CategoryGridTile extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String slug;
  final bool fromSubProducts;
  final CategoryStyle style;

  const CategoryGridTile({
    Key? key,
    required this.name,
    required this.imageUrl,
    required this.slug,
    this.fromSubProducts = false,
    this.style = CategoryStyle.standard,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (style) {
      case CategoryStyle.minimal:
        return _buildMinimalStyle();
      case CategoryStyle.elevated:
        return _buildElevatedStyle();
      case CategoryStyle.standard:
      default:
        return GridTilesCategory(
          name: name,
          imageUrl: imageUrl,
          slug: slug,
          fromSubProducts: fromSubProducts,
        );
    }
  }

  Widget _buildMinimalStyle() {
    return InkWell(
      onTap: () => _handleNavigation(),
      borderRadius: BorderRadius.circular(8.0),
      child: Container(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              flex: 3,
              child: ClipOval(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  width: 60,
                  height: 60,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Text(
                name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildElevatedStyle() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            Colors.grey[50]!,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _handleNavigation(),
          borderRadius: BorderRadius.circular(20.0),
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.0),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  name,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleNavigation() {
    // Navigation logic would go here
    debugPrint('Navigate to category: $slug');
  }
}

enum CategoryStyle {
  standard,
  minimal,
  elevated,
}