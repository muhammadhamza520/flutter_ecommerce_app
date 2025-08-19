import 'package:flutter/material.dart';
// Give carousel_slider an alias
import 'package:carousel_slider/carousel_slider.dart' as cs;

class TopPromoSlider extends StatelessWidget {
  final cs.CarouselController _controller = cs.CarouselController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(
        height: 150.0,
        width: double.infinity,
        child: cs.CarouselSlider(
          items: [
            Image.asset(
              "assets/images/promotion__one.png",
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            // Uncomment more images if needed
            // Image.asset("assets/images/promotion_two.png", fit: BoxFit.cover),
            // Image.asset("assets/images/promotion_three.png", fit: BoxFit.cover),
          ],
          carouselController: _controller,
          options: cs.CarouselOptions(
            height: 150.0,
            enlargeCenterPage: true,
            autoPlay: true,
            aspectRatio: 16 / 9,
            autoPlayCurve: Curves.fastOutSlowIn,
            enableInfiniteScroll: true,
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            viewportFraction: 0.9,
          ),
        ),
      ),
    );
  }
}
