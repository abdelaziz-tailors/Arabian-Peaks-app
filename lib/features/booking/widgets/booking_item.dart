import 'package:arabian_peaks_app/main.dart';
import 'package:arabian_peaks_app/shared/component/button/custom_button.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../localization/language_constrants.dart';
import '../../../utils/custom_themes.dart';
import 'booking_reservations_details.dart';
import 'package:intl/intl.dart';

class BookingItem extends StatefulWidget {
  const BookingItem({
    super.key,
    required this.image,
    required this.id,
    required this.status,
    required this.title,
    required this.passengers,
    required this.startDate,
    required this.location,
    required this.acceptedPassengersCount,
    required this.rejectedPassengersCount,
    required this.endDate,
  });

  final String image;
  final int id;
  final String status;
  final int acceptedPassengersCount;
  final int rejectedPassengersCount;
  final String title;
  final int passengers;

  final String startDate;
  final String endDate;

  final location;

  @override
  State<BookingItem> createState() => _BookingItemState();
}

class _BookingItemState extends State<BookingItem> {
  String formatCustomDateRange(String isoDate) {
    try {
      // تحويل النص إلى كائن DateTime مع التعامل مع التوقيت العالمي
      DateTime dateTime = DateTime.parse(isoDate).toLocal();

      // تنسيق التاريخ بالشكل المطلوب (01 Dec 2024)
      String formattedDate = DateFormat(
        "dd-MM-yyyy",
        prefs?.getString('lang'),
      ).format(dateTime);

      // إرجاع النتيجة بالشكل المطلوب
      return formattedDate;
    } catch (e) {
      return "Invalid Date Format"; // في حالة حدوث خطأ
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) {
              return BookingReservationsDetails(
                iD: widget.id,
                status: widget.status,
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
      child: Column(
        children: [
          SizedBox(height: 10),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 19),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadiusDirectional.circular(20),

                border: Border.all(
                  color: Colors.white,
                  style: BorderStyle.none,
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.only(start: 8),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.only(end: 8, top: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: getStatusColor(widget.status),
                              borderRadius: BorderRadiusDirectional.circular(8),
                              border: Border.all(color: Colors.white),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 5,
                              ),
                              child: Center(
                                child: Text(
                                  '${statusToString(widget.status)}',
                                  style: TextStyles().getSupTitleStyle(),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        CachedNetworkImage(
                          imageUrl: widget.image, // رابط افتراضي
                          imageBuilder:
                              (context, imageProvider) => Container(
                                width: 110,
                                height: 125,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  image: DecorationImage(
                                    image: imageProvider,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                          placeholder:
                              (context, url) => Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                          errorWidget:
                              (context, url, error) => Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.error,
                                  color: Colors.red,
                                ),
                              ), // في حالة فشل التحميل
                        ),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            SizedBox(height: 0.01),
                            SizedBox(
                              width: 150,
                              child: Text(
                                overflow: TextOverflow.ellipsis,
                                widget.title,
                                style: TextStyles()
                                    .getTitleStyle(fontSize: 16)
                                    .copyWith(color: const Color(0xff146AA1)),
                              ),
                            ),
                            SizedBox(
                              width: 150,
                              child: Text(
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                '${widget.location}',
                                style: TextStyles()
                                    .getSupDescriptionStyle()
                                    .copyWith(
                                      color: ColorResources.black950,
                                      fontSize: 16,
                                    ),
                              ),
                            ),
                            SizedBox(
                              child: Row(
                                children: [
                                  Text(
                                    overflow: TextOverflow.ellipsis,
                                    '${formatCustomDateRange(widget.startDate)} ~ ',
                                    style: TextStyles()
                                        .getSupDescriptionStyle()
                                        .copyWith(
                                          color: ColorResources.black950,
                                          fontSize: 14,
                                        ),
                                  ),
                                  Text(
                                    overflow: TextOverflow.ellipsis,
                                    formatCustomDateRange(widget.endDate),
                                    style: TextStyles()
                                        .getSupDescriptionStyle()
                                        .copyWith(
                                          color: ColorResources.black950,
                                          fontSize: 14,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "${getTranslated('passengers', context)} : ${widget.passengers}",
                              style: TextStyles()
                                  .getSupDescriptionStyle()
                                  .copyWith(
                                    color: ColorResources.black950,
                                    fontSize: 14,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 16,
                        end: 16,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                '${getTranslated('accepted', context)}  ',
                                style: TextStyles()
                                    .getSupDescriptionStyle()
                                    .copyWith(
                                      fontWeight: FontWeight.w300,
                                      fontSize: 16,
                                    ),
                              ),
                              Text(
                                "${widget.acceptedPassengersCount}",
                                style: TextStyles()
                                    .getSupTitleStyle(fontSize: 16)
                                    .copyWith(
                                      color: ColorResources.primaryColor2700,
                                    ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                '${getTranslated('rejected', context)}  ',
                                style: TextStyles()
                                    .getSupDescriptionStyle()
                                    .copyWith(
                                      fontWeight: FontWeight.w300,
                                      fontSize: 16,
                                    ),
                              ),
                              Text(
                                "${widget.rejectedPassengersCount}",
                                style: TextStyles()
                                    .getSupTitleStyle(fontSize: 16)
                                    .copyWith(
                                      color: ColorResources.primaryColor2700,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "pending":
        return ColorResources.pending;
      case 'confirmed':
        return ColorResources.ConfirmedColor;
      case 'cancelled':
        return ColorResources.CanceledColor;
      case 'completed':
        return ColorResources.completed;
      default:
        return const Color(0xffFBFCC5).withValues(alpha:0.5); // Default color
    }
  }

  String? statusToString(String status) {
    switch (status) {
      case "pending":
        return getTranslated('pending', Get.context!);
      case 'confirmed':
        return getTranslated('confirmed', Get.context!);
      case 'cancelled':
        return getTranslated('canceled', Get.context!);
      case 'completed':
        return getTranslated('completed', Get.context!);
      default:
        return status;
    }
  }
}

class CompanyBookingItem extends StatefulWidget {
  const CompanyBookingItem({
    super.key,
    required this.image,
    required this.id,
    required this.status,
    required this.title,
    required this.passengers,
    required this.startDate,
    required this.location,
    required this.acceptedPassengersCount,
    required this.rejectedPassengersCount,
    required this.endDate,
    this.acceptOnTap,
    this.rejectOnTap,
    this.isLoading = false,
  });

  final String image;
  final int id;
  final String status;
  final int acceptedPassengersCount;
  final int rejectedPassengersCount;
  final String title;
  final int passengers;

  final String startDate;
  final String endDate;

  final location;
  final bool isLoading;

  final void Function()? acceptOnTap;
  final void Function()? rejectOnTap;

  @override
  State<CompanyBookingItem> createState() => _CompanyBookingItemState();
}

class _CompanyBookingItemState extends State<CompanyBookingItem> {
  String formatCustomDateRange(String isoDate) {
    try {
      // تحويل النص إلى كائن DateTime مع التعامل مع التوقيت العالمي
      DateTime dateTime = DateTime.parse(isoDate).toLocal();

      // تنسيق التاريخ بالشكل المطلوب (01 Dec 2024)
      String formattedDate = DateFormat(
        "dd-MM-yyyy",
        prefs?.getString('lang'),
      ).format(dateTime);

      // إرجاع النتيجة بالشكل المطلوب
      return formattedDate;
    } catch (e) {
      return "Invalid Date Format"; // في حالة حدوث خطأ
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) {
              return BookingReservationsDetails(
                iD: widget.id,
                status: widget.status,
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
      child: Column(
        children: [
          SizedBox(height: 10),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 19),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadiusDirectional.circular(20),

                border: Border.all(
                  color: Colors.white,
                  style: BorderStyle.none,
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.only(start: 8),
                child: Column(
                  children: [
                    if (
                        widget.status != 'waiting_head_approve')
                      Padding(
                        padding: EdgeInsetsDirectional.only(end: 8, top: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: getStatusColor(widget.status),
                                borderRadius: BorderRadiusDirectional.circular(
                                  8,
                                ),
                                border: Border.all(color: Colors.white),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 5,
                                ),
                                child: Center(
                                  child: Text(
                                    '${statusToString(widget.status)}',
                                    style: TextStyles().getSupTitleStyle(),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        CachedNetworkImage(
                          imageUrl: widget.image, // رابط افتراضي
                          imageBuilder:
                              (context, imageProvider) => Container(
                                width: 110,
                                height: 125,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  image: DecorationImage(
                                    image: imageProvider,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                          placeholder:
                              (context, url) => Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                          errorWidget:
                              (context, url, error) => Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.error,
                                  color: Colors.red,
                                ),
                              ), // في حالة فشل التحميل
                        ),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            SizedBox(height: 0.01),
                            SizedBox(
                              width: 150,
                              child: Text(
                                overflow: TextOverflow.ellipsis,
                                widget.title,
                                style: TextStyles()
                                    .getTitleStyle(fontSize: 16)
                                    .copyWith(color: const Color(0xff146AA1)),
                              ),
                            ),
                            SizedBox(
                              width: 150,
                              child: Text(
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                '${widget.location}',
                                style: TextStyles()
                                    .getSupDescriptionStyle()
                                    .copyWith(
                                      color: ColorResources.black950,
                                      fontSize: 16,
                                    ),
                              ),
                            ),
                            SizedBox(
                              child: Row(
                                children: [
                                  Text(
                                    overflow: TextOverflow.ellipsis,
                                    '${formatCustomDateRange(widget.startDate)} ~ ',
                                    style: TextStyles()
                                        .getSupDescriptionStyle()
                                        .copyWith(
                                          color: ColorResources.black950,
                                          fontSize: 14,
                                        ),
                                  ),
                                  Text(
                                    overflow: TextOverflow.ellipsis,
                                    formatCustomDateRange(widget.endDate),
                                    style: TextStyles()
                                        .getSupDescriptionStyle()
                                        .copyWith(
                                          color: ColorResources.black950,
                                          fontSize: 14,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "${getTranslated('passengers', context)} : ${widget.passengers}",
                              style: TextStyles()
                                  .getSupDescriptionStyle()
                                  .copyWith(
                                    color: ColorResources.black950,
                                    fontSize: 14,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 16,
                        end: 16,
                      ),
                      child:
                          widget.isLoading
                              ? SizedBox()
                              : (widget.status == 'waiting_head_approve')
                              ? Row(
                                children: [
                                  Expanded(
                                    child: CustomButton(
                                      onTap: widget.acceptOnTap ?? () {},

                                      title:
                                          '${getTranslated("accept", context)}',
                                      color: ColorResources.primaryColor2700,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: CustomButton(
                                      onTap: widget.rejectOnTap ?? () {},

                                      title:
                                          '${getTranslated("cancel", context)}',
                                      color: ColorResources.CanceledTextColor,
                                    ),
                                  ),
                                ],
                              )
                              : SizedBox(),
                    ),
                    SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "pending":
        return ColorResources.pending;
      case 'confirmed':
        return ColorResources.ConfirmedColor;
      case 'cancelled':
        return ColorResources.CanceledColor;
      case 'completed':
        return ColorResources.completed;
      default:
        return const Color(0xffFBFCC5).withValues(alpha:0.5); // Default color
    }
  }

  String? statusToString(String status) {
    switch (status) {
      case "pending":
        return getTranslated('pending', Get.context!);
      case 'confirmed':
        return getTranslated('confirmed', Get.context!);
      case 'cancelled':
        return getTranslated('canceled', Get.context!);
      case 'completed':
        return getTranslated('completed', Get.context!);
      default:
        return status;
    }
  }
}
