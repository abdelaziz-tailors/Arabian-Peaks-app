import 'package:arabian_peaks_app/features/boat_details/controller/boat_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../localization/language_constrants.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/widgets/shimmer/ shimmer_loading. dart.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';
import '../../reserve/screens/reserve_screen.dart';
import '../widgets/about_content_widget.dart';
import '../widgets/page_view_widget.dart';
import '../widgets/reviews_content_widget.dart';

class BoatDetailsScreen extends StatefulWidget {
  const BoatDetailsScreen({
    super.key,
    required this.id,
    required this.isBooking,
  });
  final int id;
  final bool isBooking;

  @override
  State<BoatDetailsScreen> createState() => _BoatDetailsScreenState();
}

class _BoatDetailsScreenState extends State<BoatDetailsScreen> {
  bool about = true;
  bool reviews = false;
  @override
  void initState() {
    super.initState();
    Provider.of<BoatDetailsController>(
      context,
      listen: false,
    ).fetchBoatDetails(context, id: widget.id);
  }

  @override
  Widget build(BuildContext context) {
    final load = context.watch<BoatDetailsController>().isLoading;
    return Scaffold(
      body: Consumer<BoatDetailsController>(
        builder: (context, viewModel, child) {
          final products = viewModel.getBoatDetailsModel?.data;
          double number = products?.rating ?? 0;

          double formattedNumber = double.parse(number.toStringAsFixed(1));
          return load
              ? const Center(child: ShimmerLoading())
              : ListView(
                padding: EdgeInsets.zero,

                children: [
                  PageViewWidget(
                    images: products?.photos ?? [],
                    fav: products?.isFavourite ?? false,
                    id: products?.id ?? 0,
                    data: products!,
                  ),
                  SizedBox(height: 16),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16),
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    softWrap: true,
                                    textAlign: TextAlign.start,
                                    overflow: TextOverflow.ellipsis,
                                    products.name ?? '',
                                    style: TextStyles()
                                        .getRegularStyle()
                                        .copyWith(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 20,
                                          color:
                                              ColorResources.primaryColor2700,
                                        ),
                                  ),
                                  SizedBox(height: 8),
                                  SizedBox(
                                    width: 240,
                                    child: Text(
                                      products.locations!.isNotEmpty
                                          ? products.locations![0].title ?? ""
                                          : '',
                                      maxLines: 4,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyles()
                                          .getTitleStyle()
                                          .copyWith(
                                            fontWeight: FontWeight.w300,
                                            fontSize: 16,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(flex: 2),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text('$formattedNumber'),
                                      SizedBox(width: 5),
                                      const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    '${products.reviews?.length ?? 0} ${getTranslated('reviews', context)}',
                                    style: TextStyles()
                                        .getTitleStyle()
                                        .copyWith(
                                          fontWeight: FontWeight.w300,
                                          fontSize: 14,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                              onTap: () {
                                about = true;
                                reviews = false;
                                setState(() {});
                              },
                              child: Column(
                                children: [
                                  Text(
                                    '${getTranslated('about', context)}',
                                    style: TextStyles()
                                        .getTitleStyle(fontSize: 16)
                                        .copyWith(
                                          color:
                                              about
                                                  ? ColorResources
                                                      .primaryColor600
                                                  : Colors.black,
                                        ),
                                  ),
                                  SizedBox(height: 8),
                                  Container(
                                    height: 2,
                                    width: 100,
                                    color:
                                        about
                                            ? ColorResources.primaryColor600
                                            : Colors.transparent,
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                about = false;
                                reviews = true;
                                setState(() {});
                              },
                              child: Column(
                                children: [
                                  Text(
                                    '${getTranslated('reviews', context)}',
                                    style: TextStyles()
                                        .getTitleStyle(fontSize: 16)
                                        .copyWith(
                                          color:
                                              reviews
                                                  ? ColorResources
                                                      .primaryColor600
                                                  : Colors.black,
                                        ),
                                  ),
                                  SizedBox(height: 8),
                                  Container(
                                    height: 2,
                                    width: 100,
                                    color:
                                        reviews
                                            ? ColorResources.primaryColor600
                                            : Colors.transparent,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8),
                  if (about)
                    AboutContent(desc: products.description ?? '')
                  else
                    const ReviewsContent(),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 30.0,
                      vertical: 12,
                    ),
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
                                boatName: products.name ?? '',
                                id: "${products.id}",
                                boatId: "${products.id}",
                                checkIn: '',
                                checkOut: '',
                                hours: '',
                                passengers: '',
                                location: '',
                                port: products.port?.name ?? '',
                                maxPassengersCapacity:
                                    products.passengersCapacity == null
                                        ? null
                                        : int.parse(
                                          products.passengersCapacity!,
                                        ),
                              );
                            },
                          ),
                        );
                      },
                      title: '${getTranslated('reserve_now', context)}',
                      color: ColorResources.primaryColor2700,
                      buttonRadius: 16,
                    ),
                  ),
                ],
              );
        },
      ),
    );
  }
}
