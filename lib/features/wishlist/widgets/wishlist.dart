import 'package:arabian_peaks_app/features/wishlist/controller/wishlist_controller.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:arabian_peaks_app/core/helpers/utils/images.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../domain/models/wishlist_model.dart';

class Wishlist extends StatefulWidget {
  const Wishlist({
    required this.title,
    required this.image,
    required this.subtitle,
    required this.noOfPassenger,
    required this.location,
    required this.port,
    required this.reservationId,
    required this.ontap,
    required this.fav,
    super.key,
    required this.data,
    required this.reserveTap,
  });
  final Data data;
  final int reservationId;
  final String title;
  final String image;
  final String subtitle;
  final int noOfPassenger;
  final String location;
  final String port;
  final void Function()? ontap;
  final void Function() reserveTap;
  final bool fav;

  @override
  State<Wishlist> createState() => _WishlistState();
}

class _WishlistState extends State<Wishlist> {
  final bool _isRemoved = false; // Track if item is removed

  @override
  Widget build(BuildContext context) {
    if (_isRemoved) return const SizedBox.shrink(); // Hide UI if removed
    return _buildCard();
  }

  void _showRemoveBoatBottomSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 72,
                    height: 4,
                    decoration: BoxDecoration(
                      color: ColorResources.primaryColor600,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  context.strings.remove_boat_button,
                  style: TextStyles().getRegularStyle(),
                ),
                const SizedBox(height: 12),
                Text(
                  context.strings.remove_boat,
                  textAlign: TextAlign.center,
                  style: TextStyles().getRegularStyle().copyWith(
                    color: ColorResources.gray,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        buttonRadius: 12,
                        onTap: () {
                          Navigator.pop(context);
                        },
                        title: context.strings.cancel,
                        color: ColorResources.primaryColor600,
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: CustomButton(
                        buttonRadius: 12,
                        loading:
                            Provider.of<WishlistController>(
                              context,
                              listen: false,
                            ).isLoading,
                        loadColor: const Color(0xffEF676B),
                        onTap: () {
                          Provider.of<WishlistController>(
                            context,
                            listen: false,
                          ).wishlistToggle(context, widget.data);
                          Navigator.pop(context);
                        },

                        title: context.strings.yes_remove,
                        textColor: const Color(0xffEF676B),
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Actual Card UI
  Widget _buildCard() {
    return GestureDetector(
      onTap: widget.ontap,
      child: Card(
        color: Colors.white,
        shadowColor: Colors.white,
        elevation: 1,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              SizedBox(
                height: 120,
                width: 120,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    fit: BoxFit.cover,
                    imageUrl: widget.image,
                    errorWidget: (context, url, error) => Image.network(
                      'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: TextStyles()
                          .getTitleStyle(fontSize: 16)
                          .copyWith(color: ColorResources.primaryColor600),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          widget.subtitle,
                          style: TextStyles().getSupDescriptionStyle(
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(width: 4),
                        Container(
                          height: 4,
                          width: 4,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: ColorResources.primaryColor600,
                          ),
                        ),
                        SizedBox(width: 4),
                        SizedBox(
                          width: 80,
                          child: Text(
                            overflow: TextOverflow.ellipsis,
                            '${widget.noOfPassenger} ${context.strings.passenger}',
                            style: TextStyles().getSupDescriptionStyle(),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      widget.location,
                      style: TextStyles().getSupDescriptionStyle(),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            onTap: widget.reserveTap,
                            title: context.strings.reserve_now,
                            color: ColorResources.primaryColor600,
                            height: 48,
                            buttonRadius: 12,
                          ),
                        ),
                        SizedBox(width: 6),
                        GestureDetector(
                          onTap: () {
                            _showRemoveBoatBottomSheet(context);
                          },
                          child:
                              widget.fav
                                  ? SvgPicture.asset('assets/svg/fav.svg')
                                  : SvgPicture.asset(
                                    height: 24,
                                    width: 24,
                                    Images.hearticonsvg,
                                    colorFilter: ColorFilter.mode(
                                      Colors.black,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
