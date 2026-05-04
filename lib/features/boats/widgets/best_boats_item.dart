import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/features/wishlist/controller/wishlist_controller.dart';
import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/flutter_toast.dart';
import 'package:arabian_peaks_app/core/helpers/utils/images.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../../boat_details/screens/boat_details_screen.dart';
import '../../reserve/screens/reserve_screen.dart';
import '../domain/models/best_boats_model.dart';

class BestBoatsItem extends StatelessWidget {
  final BestBoats bestBoats;
  const BestBoatsItem({super.key, required this.bestBoats});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) {
              return BoatDetailsScreen(id: bestBoats.id ?? 0, isBooking: false);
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
      child: _buildCard(context, bestBoats),
    );
  }

  Widget _buildCard(BuildContext context, BestBoats bestBoats) {
    return Card(
      child: Container(
        width: 265,
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                placeholder:
                    (context, url) => Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        height: 130,
                        width: 260,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                        ),
                      ),
                    ),
                errorWidget:
                    (context, url, error) => const Icon(Icons.error_outline),
                imageUrl: bestBoats.photos?[0] ?? '',
                height: 130,
                width: 260,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 8),
            Text(
              bestBoats.name ?? '',
              style: TextStyles()
                  .getTitleStyle(fontSize: 16)
                  .copyWith(color: ColorResources.primaryColor2700),
            ),
            Row(
              spacing: 4,
              children: [
                Text(
                  bestBoats.boatShape ?? '',
                  style: TextStyles().getTitleStyle().copyWith(
                    fontWeight: FontWeight.w300,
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
                  '${bestBoats.passengersCapacity ?? ''} ${context.strings.passenger}',
                  style: TextStyles().getTitleStyle().copyWith(
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
            Text(
              '${bestBoats.locations!.isNotEmpty ? bestBoats.locations![0].title : ''}',
              overflow: TextOverflow.ellipsis,
              style: TextStyles().getTitleStyle().copyWith(
                fontWeight: FontWeight.w300,
              ),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onTap: () {
                      bestBoats.port!.name != null
                          ? Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder: (
                                context,
                                animation,
                                secondaryAnimation,
                              ) {
                                return ReserveScreen(
                                  isUpdate: false,
                                  boatName: bestBoats.name ?? '',
                                  id: "${bestBoats.id}",
                                  boatId: "${bestBoats.id}",
                                  checkIn: '',
                                  checkOut: '',
                                  hours: '',
                                  passengers: '',
                                  location: '',
                                  port: bestBoats.port?.name ?? '',
                                  maxPassengersCapacity:
                                      bestBoats.passengersCapacity == null
                                          ? null
                                          : int.parse(
                                            bestBoats.passengersCapacity!,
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
                          )
                          : FlutterToast.showToast(
                            'Port not available',
                            type: ToastType.warning,
                          );
                    },

                    title: context.strings.reserve_now,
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
                    wishlist.wishlistToggle(context, bestBoats);
                  },
                  child: SvgPicture.asset(
                    height: 24,
                    width: 24,
                    bestBoats.isFavourite!
                        ? 'assets/svg/fav.svg'
                        : Images.hearticonsvg,
                    colorFilter:
                        bestBoats.isFavourite!
                            ? null
                            : ColorFilter.mode(Colors.black, BlendMode.srcIn),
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
