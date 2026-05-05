import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/features/boat_details/screens/boat_details_screen.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/images.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../../reserve/screens/reserve_screen.dart';
import '../../wishlist/controller/wishlist_controller.dart';
import '../domain/models/recommended_boats.dart';

class RecommendedBoatsItem extends StatelessWidget {
  final RecommendedBoats recommendedBoats;
  const RecommendedBoatsItem({super.key, required this.recommendedBoats});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      /*onTap: () {
        recommendedBoats.port!.name != null
            ? Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) {
                  return ReserveScreen(
                    isUpdate: false,
                    boatName: recommendedBoats.name ?? '',
                    id: "${recommendedBoats.id}",
                    boatId: "${recommendedBoats.id}",
                    checkIn: '',
                    checkOut: '',
                    hours: '',
                    passengers: '',
                    location: '',
                    port: recommendedBoats.port?.name ?? '',
                    maxPassengersCapacity:
                        recommendedBoats.passengersCapacity == null
                            ? null
                            : int.parse(recommendedBoats.passengersCapacity!),
                  );
                },
                transitionsBuilder: (
                  context,
                  animation,
                  secondaryAnimation,
                  child,
                ) {
                  const begin = 1.2;
                  const end = 1.0;
                  const curve = Curves.fastEaseInToSlowEaseOut;
                  var tween = Tween(
                    begin: begin,
                    end: end,
                  ).chain(CurveTween(curve: curve));
                  var scaleAnimation = animation.drive(tween);

                  return ScaleTransition(scale: scaleAnimation, child: child);
                },
              ),
            )
            : FlutterToast.showToast(
              'Port not available',
              type: ToastType.warning,
            );
      },*/
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) {
              return BoatDetailsScreen(
                id: recommendedBoats.id ?? 0,
                isBooking: false,
              );
            },
            transitionsBuilder: (
              context,
              animation,
              secondaryAnimation,
              child,
            ) {
              const begin = 1.2;
              const end = 1.0;
              const curve = Curves.fastEaseInToSlowEaseOut;
              var tween = Tween(
                begin: begin,
                end: end,
              ).chain(CurveTween(curve: curve));
              var scaleAnimation = animation.drive(tween);

              return ScaleTransition(scale: scaleAnimation, child: child);
            },
          ),
        );
      },

      child: _buildCard(context, recommendedBoats),
    );
  }

  Widget _buildCard(BuildContext context, RecommendedBoats recommendedBoats) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: recommendedBoats.photos?[0] ?? '',
                placeholder:
                    (context, url) => Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        height: 150,
                        width: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white,
                        ),
                      ),
                    ),
                errorWidget:
                    (context, url, error) => Image.network(
                      'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
                      fit: BoxFit.cover,
                    ),
                height: 150,
                width: 120,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  recommendedBoats.name ?? '',
                  style: TextStyles().getTitleStyle().copyWith(
                    fontWeight: FontWeight.w500,
                    color: ColorResources.primaryColor2700,
                    fontSize: 16,
                  ),
                ),
                Row(
                  spacing: 4,
                  children: [
                    Text(
                      recommendedBoats.boatShape ?? '',
                      style: TextStyles().getTitleStyle().copyWith(
                        fontWeight: FontWeight.w300,

                        fontSize: 16,
                      ),
                    ),
                    Container(
                      width: 4,
                      height: 4,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorResources.primaryColor2700,
                      ),
                    ),
                    Text(
                      '${recommendedBoats.passengersCapacity ?? ''} ${context.strings.passenger}',
                      style: TextStyles().getTitleStyle().copyWith(
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 125,
                  child: Text(
                    '${recommendedBoats.locations!.isNotEmpty ? recommendedBoats.locations![0].title : ''}',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles().getTitleStyle().copyWith(
                      fontWeight: FontWeight.w300,

                      fontSize: 16,
                    ),
                  ),
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: 156,
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          onTap: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (
                                  context,
                                  animation,
                                  secondaryAnimation,
                                ) {
                                  return ReserveScreen(
                                    isUpdate: false,
                                    boatName: recommendedBoats.name ?? '',
                                    id: "${recommendedBoats.id}",
                                    boatId: "${recommendedBoats.id}",
                                    checkIn: '',
                                    checkOut: '',
                                    hours: '',
                                    passengers: '',
                                    location: '',
                                    port: recommendedBoats.port?.name ?? '',
                                    maxPassengersCapacity:
                                        recommendedBoats.passengersCapacity ==
                                                null
                                            ? null
                                            : int.parse(
                                              recommendedBoats
                                                  .passengersCapacity!,
                                            ),
                                  );
                                },
                                transitionsBuilder: (
                                  context,
                                  animation,
                                  secondaryAnimation,
                                  child,
                                ) {
                                  const begin = 1.2;
                                  const end = 1.0;
                                  const curve = Curves.fastEaseInToSlowEaseOut;
                                  var tween = Tween(
                                    begin: begin,
                                    end: end,
                                  ).chain(CurveTween(curve: curve));
                                  var scaleAnimation = animation.drive(tween);

                                  return ScaleTransition(
                                    scale: scaleAnimation,
                                    child: child,
                                  );
                                },
                              ),
                            );
                          },
                          title: context.strings.reserve,
                          color: ColorResources.primaryColor2700,
                        ),
                      ),
                      SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          final wishlist = Provider.of<WishlistController>(
                            context,
                            listen: false,
                          );
                          wishlist.wishlistToggle(context, recommendedBoats);
                        },
                        child: SvgPicture.asset(
                          height: 24,
                          width: 24,
                          recommendedBoats.isFavourite!
                              ? 'assets/svg/fav.svg'
                              : Images.hearticonsvg,
                          colorFilter:
                              recommendedBoats.isFavourite!
                                  ? null
                                  : ColorFilter.mode(
                                    Colors.black,
                                    BlendMode.srcIn,
                                  ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
