import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:skin_firts_app/core/app_theme.dart';

class ImageSlider extends StatefulWidget {
  final double borderRadius;
  final int visibleImages;
  final Duration slideDuration;

  const ImageSlider({
    super.key,
    this.borderRadius = 24,
    this.visibleImages = 1,
    this.slideDuration = const Duration(seconds: 3),
  });
  @override
  State<ImageSlider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  late final PageController _controller;
  int _currentPage = 0;
  Timer? _timer;

  final List<String> _images = [
    'assets/images/slider1.png',
    'assets/images/slider3.png',
    'assets/images/slider2.png',
  ];
  @override

  //--------------------------------------------------------------------------------------------------------

  void initState() {
    super.initState();
    _controller = PageController(
      viewportFraction: 1 / widget.visibleImages,
    );
    _startAutoSlide();
  }
  void _startAutoSlide() {
    _timer = Timer.periodic(widget.slideDuration, (timer) {
      if (_currentPage < _images.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _controller.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }
  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }
  @override

  //--------------------------------------------------------------------------------------------------------

  Widget build(BuildContext context) {
    return SizedBox(
      height: 22.h,
      width: 34.2.h,
      child: PageView.builder(
        controller: _controller,
        itemCount: _images.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: Container(
                color: AppTheme.primaryColor,
                child: Image.asset(
                  _images[index],
                  fit: BoxFit.contain,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
