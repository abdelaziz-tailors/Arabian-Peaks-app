import 'package:arabian_peaks_app/features/wishlist/controller/wishlist_controller.dart';
import 'package:arabian_peaks_app/features/wishlist/widgets/wishlist.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/widgets/no_data_found_screen.dart';
import '../../boat_details/screens/boat_details_screen.dart';
import '../../reserve/screens/reserve_screen.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<WishlistController>(context, listen: false).getWishList();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final load = context.watch<WishlistController>().isLoading;
    return Scaffold(
      appBar: CustomAppBar(title: '${getTranslated('wishlist', context)}'),
      body: RefreshIndicator(
        backgroundColor: ColorResources.primaryColor2700,
        color: Colors.white,
        onRefresh: () async {
          await Provider.of<WishlistController>(
            context,
            listen: false,
          ).getWishList();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Skeletonizer(
            enabled: load,
            child: Consumer<WishlistController>(
              builder: (context, viewModel, child) {
                final products = viewModel.wishlistModel?.data;
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.0),
                  child:
                      products != null
                          ? products.isNotEmpty
                              ? ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: products.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Wishlist(
                                    fav: products[index].isFavourite!,
                                    ontap: () {
                                      Navigator.push(
                                        context,
                                        PageRouteBuilder(
                                          pageBuilder: (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                          ) {
                                            return BoatDetailsScreen(
                                              id: products[index].id ?? 0,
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
                                            const curve =
                                                Curves.fastEaseInToSlowEaseOut;
                                            var tween = Tween(
                                              begin: begin,
                                              end: end,
                                            ).chain(CurveTween(curve: curve));
                                            var scaleAnimation = animation
                                                .drive(tween);

                                            return ScaleTransition(
                                              scale: scaleAnimation,
                                              child: child,
                                            );
                                          },
                                        ),
                                      );
                                    },
                                    reserveTap: () {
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
                                              boatName:
                                                  products[index].name ?? '',
                                              id: "${products[index].id}",
                                              boatId: "${products[index].id}",
                                              checkIn: '',
                                              checkOut: '',
                                              hours: '',
                                              passengers: '',
                                              location: '',
                                              port:
                                                  products[index].port?.name ??
                                                  '',
                                              maxPassengersCapacity:
                                                  products[index]
                                                              .passengersCapacity ==
                                                          null
                                                      ? null
                                                      : int.parse(
                                                        products[index]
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
                                            const curve =
                                                Curves.fastEaseInToSlowEaseOut;
                                            var tween = Tween(
                                              begin: begin,
                                              end: end,
                                            ).chain(CurveTween(curve: curve));
                                            var scaleAnimation = animation
                                                .drive(tween);

                                            return ScaleTransition(
                                              scale: scaleAnimation,
                                              child: child,
                                            );
                                          },
                                        ),
                                      );
                                    },
                                    reservationId: products[index].id!,
                                    title: products[index].name!,
                                    image: products[index].photos![0],
                                    subtitle: products[index].boatShape!,
                                    noOfPassenger: int.parse(
                                      products[index].passengersCapacity!,
                                    ),
                                    location:
                                        products[index].locations![0].title!,
                                    data: products[index],
                                    port: products[index].port!.name!,
                                  );
                                },
                              )
                              : Center(
                                child: NoDataFoundScreen(
                                  text:
                                      '${getTranslated('no_favorites', context)}',
                                  desc:
                                      '${getTranslated('no_favorites_message', context)}',
                                  icon: 'assets/svg/wishlist_empty.svg',
                                ),
                              )
                          : ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: 3,
                            itemBuilder: (BuildContext context, int index) {
                              return _buildShimmerEffect();
                            },
                            separatorBuilder: (
                              BuildContext context,
                              int index,
                            ) {
                              return SizedBox(height: 12);
                            },
                          ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerEffect() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Card(
        color: Colors.white,
        shadowColor: Colors.white,
        elevation: 1,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(height: 100, color: Colors.white),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 16,
                      color: Colors.white,
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Container(width: 75, height: 12, color: Colors.white),
                        SizedBox(width: 4),
                        Container(
                          height: 8,
                          width: 8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 4),
                        Container(width: 50, height: 12, color: Colors.white),
                      ],
                    ),
                    SizedBox(height: 8),
                    Container(width: 120, height: 12, color: Colors.white),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Container(height: 48, color: Colors.white),
                        ),
                        SizedBox(width: 8),
                        Container(height: 22, width: 22, color: Colors.white),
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
