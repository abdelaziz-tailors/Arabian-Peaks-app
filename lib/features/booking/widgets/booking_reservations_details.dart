import 'package:arabian_peaks_app/features/booking/controller/booking_controller.dart';
import 'package:arabian_peaks_app/features/booking/widgets/passengers_item_reservations.dart';
import 'package:arabian_peaks_app/features/booking/widgets/rate_boat_screen.dart';
import 'package:arabian_peaks_app/features/booking/widgets/slider_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../main.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/widgets/shimmer/ shimmer_loading. dart.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';
import '../../../utils/flutter_toast.dart';
import 'package:intl/intl.dart';

import '../../passenger/controller/passenger_controller.dart';
import '../../reserve/screens/reserve_screen.dart';

class BookingReservationsDetails extends StatefulWidget {
  const BookingReservationsDetails({
    super.key,
    required this.iD,
    required this.status,
  });
  final int iD;
  final String status;
  @override
  State<BookingReservationsDetails> createState() =>
      _BookingReservationsDetailsState();
}

class _BookingReservationsDetailsState
    extends State<BookingReservationsDetails> {
  @override
  void initState() {
    super.initState();
    Provider.of<BookingController>(
      context,
      listen: false,
    ).fetchOneReservations(context, id: widget.iD);
  }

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

  String capitalize(String text) {
    if (text.isEmpty) {
      return text;
    }
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BookingController>(
      builder: (context, BookingController viewModel, child) {
        final booking = viewModel.bookingReservationDetailsModel?.data;
        final passengers =
            viewModel.bookingReservationDetailsModel?.data?.passengers ?? [];
        final load = context.watch<BookingController>().isLoading;
        return load
            ? const ShimmerLoading()
            : Scaffold(
              body: Consumer<BookingController>(
                builder: (context, viewModel, child) {
                  return booking != null
                      ? ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          SliderViewWidget(
                            data: booking,
                            images: booking.boat?.photos ?? [],
                            fav: booking.boat?.isFavourite ?? false,
                            id: widget.iD,
                          ),
                          SizedBox(height: 16),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            margin: EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: getStatusColor(
                                          booking.status ?? '',
                                        ),
                                        borderRadius:
                                            BorderRadiusDirectional.circular(8),
                                        border: Border.all(color: Colors.white),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 5,
                                        ),
                                        child: Center(
                                          child: Text(
                                            '${statusToString('${booking.status}')}',
                                            style: TextStyles()
                                                .getSupTitleStyle()
                                                .copyWith(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                Text(
                                  booking.boat?.name ?? '',
                                  style: TextStyles()
                                      .getTitleStyle(fontSize: 20)
                                      .copyWith(
                                        color: ColorResources.primaryColor2700,
                                      ),
                                ),

                                SizedBox(height: 8),
                                Text(
                                  '${booking.location?.title ?? ''}, ${booking.boat?.port?.name ?? ''}',
                                  style: TextStyles().getSupDescriptionStyle(),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  '${formatCustomDateRange(booking.startTime.toString())} ~ ${formatCustomDateRange(booking.endTime.toString())}',
                                  style: TextStyles().getSupDescriptionStyle(),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  '${getTranslated('passengers', context)} : ${booking.passengersCount ?? '0'}',
                                  style: TextStyles().getSupDescriptionStyle(),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Text(
                                      '${getTranslated('accepted', context)}',
                                      style:
                                          TextStyles().getSupDescriptionStyle(),
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      booking.acceptedPassengersCount ?? '',
                                      style: TextStyles()
                                          .getSupTitleStyle()
                                          .copyWith(
                                            color:
                                                ColorResources.primaryColor2700,
                                          ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      '${getTranslated('rejected', context)}',
                                      style:
                                          TextStyles().getSupDescriptionStyle(),
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      booking.rejectedPassengersCount ?? '',
                                      style: TextStyles()
                                          .getSupTitleStyle()
                                          .copyWith(
                                            color:
                                                ColorResources.primaryColor2700,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 12),
                          ListView.builder(
                            padding: EdgeInsets.zero,
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: passengers.length,
                            itemBuilder: (context, index) {
                              final passenger = passengers[index];
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: PassengersItemReservations(
                                    reservationsId: '${widget.iD}',
                                    passenger: passenger,
                                    onDelete:
                                        () => _showDeleteSheet(
                                          context,
                                          passengerId: passenger.id,
                                        ),
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 80),
                        ],
                      )
                      : const SizedBox();
                },
              ),
              floatingActionButton: Padding(
                padding: EdgeInsetsDirectional.only(start: 32),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        onTap: () {
                          widget.status == 'completed'
                              ? Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => RatingBoatScreen(
                                        data:
                                            Provider.of<BookingController>(
                                                  context,
                                                  listen: false,
                                                )
                                                .bookingReservationDetailsModel
                                                ?.data,
                                      ),
                                ),
                              )
                              : Navigator.pop(context);
                        },
                        color: ColorResources.white,
                        textColor: ColorResources.primaryColor2700,
                        title:
                            '${widget.status == 'completed' ? getTranslated('rate_boat', context) : getTranslated('cancel', context)}',
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: CustomButton(
                        onTap: () {
                          booking?.boat?.port?.name != null
                              ? widget.status == 'completed'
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

                                          id: '${booking?.id}',
                                          boatId: '${booking?.boatId}',
                                          checkIn:
                                              booking?.startTime.toString() ??
                                              '',
                                          checkOut:
                                              booking?.endTime.toString() ?? '',
                                          hours: '${booking?.totalHours}',
                                          passengers:
                                              '${booking?.passengersCount}',
                                          location:
                                              booking?.location?.title ?? '',
                                          port: booking?.boat?.port?.name ?? '',
                                          boatName: '${booking?.boat?.name}',
                                          maxPassengersCapacity:
                                              booking
                                                          ?.boat
                                                          ?.passengersCapacity ==
                                                      null
                                                  ? null
                                                  : int.parse(
                                                    booking!
                                                        .boat!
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
                                        var scaleAnimation = animation.drive(
                                          tween,
                                        );

                                        return ScaleTransition(
                                          scale: scaleAnimation,
                                          child: child,
                                        );
                                      },
                                    ),
                                  )
                                  : Navigator.push(
                                    context,
                                    PageRouteBuilder(
                                      pageBuilder: (
                                        context,
                                        animation,
                                        secondaryAnimation,
                                      ) {
                                        return ReserveScreen(
                                          isUpdate: true,
                                          id: '${booking?.id}',
                                          boatId: '${booking?.boatId}',
                                          checkIn:
                                              booking?.startTime.toString() ??
                                              '',
                                          checkOut:
                                              booking?.endTime.toString() ?? '',
                                          hours: '${booking?.totalHours}',
                                          passengers:
                                              '${booking?.passengersCount}',
                                          location:
                                              booking?.location?.title ?? '',
                                          port: booking?.boat?.port?.name ?? '',
                                          boatName: '${booking?.boat?.name}',
                                          maxPassengersCapacity:
                                              booking
                                                          ?.boat
                                                          ?.passengersCapacity ==
                                                      null
                                                  ? null
                                                  : int.parse(
                                                    booking!
                                                        .boat!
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
                                        var scaleAnimation = animation.drive(
                                          tween,
                                        );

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
                        textColor: ColorResources.white,
                        color: ColorResources.primaryColor2700,
                        title:
                            '${widget.status == 'completed' ? getTranslated('re_'
                                'booking', context) : getTranslated('edit_'
                                'reservation', context)}',
                      ),
                    ),
                  ],
                ),
              ),
            );
      },
    );
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "pending":
        return ColorResources.pending;
      case 'upcoming':
        return ColorResources.upcoming;
      case 'ongoing':
        return Colors.green.withValues(alpha: 0.5);
      case 'completed':
        return ColorResources.completed;
      case 'confirmed':
        return ColorResources.confirmedColor;
      default:
        return const Color(0xffFBFCC5).withValues(alpha: 0.5); // Default color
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

  void _showDeleteSheet(BuildContext context, {required passengerId}) {
    showModalBottomSheet(
      backgroundColor: const Color(0xffFCFCFC),
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 250,
          child: Column(
            children: [
              const SizedBox(height: 12),
              Center(
                child: Container(
                  height: 4,
                  width: 72,
                  decoration: BoxDecoration(
                    color: ColorResources.primaryColor2700,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Container(),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(width: 1.5),
                        ),
                        child: const Icon(Icons.close, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "${getTranslated('remove_passenger', context)}",
                style: TextStyles().getSupTitleStyle(fontSize: 16),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "${getTranslated('remove_passenger_confirmation', context)}",
                  style: TextStyles().getSupTitleStyle().copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: CustomButton(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        title: '${getTranslated('cancel', context)}',
                        color: ColorResources.primaryColor2700,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Consumer<PassengerController>(
                        builder: (
                          BuildContext context,
                          PassengerController value,
                          Widget? child,
                        ) {
                          return CustomButton(
                            onTap: () {
                              value.deletePassenger(
                                context,
                                id: passengerId,
                                reservationsId: widget.iD,
                              );
                            },
                            title: '${getTranslated('yes_remove', context)}',
                            textColor: const Color(0xffEF676B),
                            color: Colors.white,
                            loadColor: const Color(0xffEF676B),
                            loading: value.removePassengersLoading,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
