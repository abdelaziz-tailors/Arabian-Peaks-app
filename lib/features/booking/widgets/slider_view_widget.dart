import 'dart:math';

import 'package:arabian_peaks_app/features/booking/domain/models/booking_reservation_details_model.dart';
import 'package:arabian_peaks_app/features/wishlist/controller/wishlist_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/widgets/arrow_back_widget.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../../../core/helpers/utils/images.dart';

class SliderViewWidget extends StatefulWidget {
  final List<String> images;
  final bool fav;
  final int id;
  final BookingReservationDetails data;
  const SliderViewWidget({
    super.key,
    required this.images,
    required this.fav,
    required this.id,
    required this.data,
  });

  @override
  State<SliderViewWidget> createState() => _SliderViewWidgetState();
}

class _SliderViewWidgetState extends State<SliderViewWidget> {
  int activeIndex = 0;
  late bool _isFav;

  @override
  void initState() {
    super.initState();
    _isFav = widget.fav;
  }

  void _toggleFavorite() {
    setState(() {
      _isFav = !_isFav;
    });
    Provider.of<WishlistController>(
      context,
      listen: false,
    ).wishlistToggle(context, widget.data);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          CarouselSlider(
            items:
                widget.images.isNotEmpty
                    ? widget.images.map((e) => _buildImageContainer(e)).toList()
                    : [_buildPlaceholder()],
            options: CarouselOptions(
              autoPlay: widget.images.isNotEmpty,
              enlargeCenterPage: true,
              viewportFraction: 1,
              aspectRatio: 1.05,
              enableInfiniteScroll: false,
              onPageChanged: (index, reason) {
                setState(() {
                  activeIndex = index;
                });
              },
            ),
          ),
          Positioned(
            bottom: 20,
            left: MediaQuery.of(context).size.width / 2 - 20,
            child: _buildIndicator(),
          ),
          Positioned(top: 52, left: 16, right: 16, child: _buildTopBar()),
        ],
      ),
    );
  }

  Widget _buildImageContainer(String url) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadiusDirectional.only(
          bottomStart: Radius.circular(25),
          bottomEnd: Radius.circular(25),
        ),
        image: DecorationImage(
          fit: BoxFit.cover,
          image: CachedNetworkImageProvider(url),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      height: 250,
      color: Colors.grey.shade300,
      child: const Center(
        child: Icon(Icons.image, size: 50, color: Colors.grey),
      ),
    );
  }

  Widget _buildIndicator() {
    return AnimatedSmoothIndicator(
      activeIndex: activeIndex,
      count: widget.images.isNotEmpty ? widget.images.length : 1,
      effect: const ExpandingDotsEffect(
        dotColor: Colors.white,
        activeDotColor: Colors.blue,
        dotHeight: 5,
        dotWidth: 6,
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Transform.rotate(
          angle: context.isArabic ? pi : 0,
          child: _buildIconButton(Images.arrowLeft, () {
            Navigator.pop(context);
          }, Colors.black),
        ),
        Text(
          context.strings.details,
          style: TextStyles().getTitleStyle().colorWhite(),
        ),
        _buildIconButton(
          !_isFav ? Images.hearticonsvg : 'assets/svg/fav.svg',
          _toggleFavorite,
          _isFav ? Colors.red : Colors.black,
        ),
      ],
    );
  }

  Widget _buildIconButton(String asset, VoidCallback onTap, Color color) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.45),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ArrowBackWidget(icon: asset, height: 22, width: 22),
      ),
    );
  }
}
