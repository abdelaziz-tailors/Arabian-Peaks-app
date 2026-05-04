import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/core/helpers/utils/images.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../../../core/helpers/utils/flutter_toast.dart';
import '../../reserve/screens/reserve_screen.dart';
import '../../wishlist/controller/wishlist_controller.dart';
import '../domain/models/all_boat_model.dart';

class AllBoatItem extends StatelessWidget {
  final AllBoatData allBoat;
  const AllBoatItem({super.key, required this.allBoat});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        allBoat.port!.name != null
            ? Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) {
                  return ReserveScreen(
                    isUpdate: false,

                    boatName: allBoat.name ?? '',
                    id: "${allBoat.id}",
                    boatId: "${allBoat.id}",
                    checkIn: '',
                    checkOut: '',
                    hours: '',
                    passengers: '',
                    location: '',
                    port: allBoat.port?.name ?? '',
                    maxPassengersCapacity:
                        allBoat.passengersCapacity == null
                            ? null
                            : int.parse(allBoat.passengersCapacity!),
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
      },

      child: _buildCard(context, allBoat),
    );
  }

  Widget _buildCard(BuildContext context, AllBoatData allBoat) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CachedNetworkImage(
              placeholder:
                  (context, url) => Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      height: 110,
                      width: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                    ),
                  ),
              errorWidget:
                  (context, url, error) => const Icon(Icons.error_outline),
              imageUrl: allBoat.photos?[0] ?? '',
              height: 110,
              width: 110,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.45,
                child: Text(
                  allBoat.name ?? '',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles()
                      .getTitleStyle(fontSize: 16)
                      .copyWith(color: ColorResources.primaryColor2700),
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.49,
                child: Row(
                  spacing: 4,
                  children: [
                    Text(
                      allBoat.boatShape ?? '',
                      style: TextStyles().getTitleStyle().copyWith(
                        color: ColorResources.black950,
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
                    Flexible(
                      child: Text(
                        overflow: TextOverflow.ellipsis,
                        '${allBoat.passengersCapacity ?? ''} ${context.strings.passenger}',
                        style: TextStyles().getTitleStyle().copyWith(
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${allBoat.locations!.isNotEmpty ? allBoat.locations![0].title : ''}',
                overflow: TextOverflow.ellipsis,
                style: TextStyles().getTitleStyle().copyWith(
                  fontWeight: FontWeight.w300,
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.50,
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
                                  boatName: allBoat.name ?? '',
                                  id: "${allBoat.id}",
                                  boatId: "${allBoat.id}",
                                  checkIn: '',
                                  checkOut: '',
                                  hours: '',
                                  passengers: '',
                                  location: '',
                                  port: allBoat.port?.name ?? '',
                                  maxPassengersCapacity:
                                      allBoat.passengersCapacity == null
                                          ? null
                                          : int.parse(
                                            allBoat.passengersCapacity!,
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

                        title: context.strings.reserve_now,
                        color: ColorResources.primaryColor2700,
                      ),
                    ),
                    SizedBox(width: 6),
                    GestureDetector(
                      onTap: () {
                        final wishlist = Provider.of<WishlistController>(
                          context,
                          listen: false,
                        );
                        wishlist.wishlistToggle(context, allBoat);
                      },
                      child: SvgPicture.asset(
                        height: 24,
                        width: 24,
                        allBoat.isFavourite!
                            ? 'assets/svg/fav.svg'
                            : Images.hearticonsvg,
                        colorFilter:
                            allBoat.isFavourite!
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
    );
  }
}
