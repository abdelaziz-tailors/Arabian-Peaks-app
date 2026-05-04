import 'package:arabian_peaks_app/features/booking/controller/booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import '../../../core/shared/widgets/no_data_found_screen.dart';
import 'booking_item.dart';

class AllPageScreen extends StatefulWidget {
  const AllPageScreen({
    super.key,
    required this.status,
    this.isCompany = false,
  });

  final String status;
  final bool isCompany;

  @override
  State<AllPageScreen> createState() => _AllPageScreenState();
}

class _AllPageScreenState extends State<AllPageScreen> {
  @override
  void initState() {
    super.initState();
    !widget.isCompany
        ? Provider.of<BookingController>(
          context,
          listen: false,
        ).fetchReservations(context, status: widget.status)
        : Provider.of<BookingController>(
          context,
          listen: false,
        ).fetchCompanyReservations(context);
  }

  @override
  Widget build(BuildContext context) {
    final load = Provider.of<BookingController>(context).isLoading;
    return load ||
            Provider.of<BookingController>(
                  context,
                ).bookingReservationModel?.data ==
                null
        ? Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
          child: ListView(
            children: List.generate(
              3,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: _buildShimmerEffect(),
              ),
            ),
          ),
        )
        : Consumer<BookingController>(
          builder: (context, viewModel, child) {
            return viewModel.bookingReservationModel!.data!.isEmpty
                ? NoDataFoundScreen(
                  text: context.strings.no_Booking_found,
                  desc: '',
                )
                : Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: viewModel.bookingReservationModel?.data!.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final products = viewModel.bookingReservationModel?.data;
                      return widget.isCompany
                          ? CompanyBookingItem(
                            acceptOnTap: () {
                              Provider.of<BookingController>(
                                context,
                                listen: false,
                              ).changeReservationStatus(
                                context,
                                id: products[index].id!,
                                status: "pending",
                              );
                            },
                            rejectOnTap: () {
                              Provider.of<BookingController>(
                                context,
                                listen: false,
                              ).changeReservationStatus(
                                context,
                                id: products[index].id!,
                                status: "cancelled",
                              );
                            },
                            isLoading:
                                Provider.of<BookingController>(
                                  context,
                                  listen: false,
                                ).reservationStatusIsLoading,
                            image: products![index].boat?.photos?[0] ?? '',
                            status: products[index].status ?? '',
                            title: products[index].boat?.name ?? '',
                            startDate: products[index].startTime ?? '',
                            endDate: products[index].endTime ?? '',
                            location:
                                '${products[index].locations?.title ?? ''} - ${products[index].boat?.port?.name ?? ''}',
                            acceptedPassengersCount:
                                int.parse(products[index].acceptedPassengersCount ?? '0'),
                            rejectedPassengersCount:
                                int.parse(products[index].rejectedPassengersCount ?? '0'),
                            passengers: int.parse(
                              products[index].passengersCount ?? '0',
                            ),
                            id: products[index].id ?? 0,
                          )
                          : BookingItem(
                            image: products![index].boat?.photos?[0] ?? '',
                            status: products[index].status ?? '',
                            title: products[index].boat?.name ?? '',
                            startDate: products[index].startTime ?? '',
                            endDate: products[index].endTime ?? '',
                            location:
                                '${products[index].locations?.title ?? ''} - ${products[index].boat?.port?.name ?? ''}',
                            acceptedPassengersCount:
                                int.parse(products[index].acceptedPassengersCount ?? '0'),
                            rejectedPassengersCount:
                                int.parse(products[index].rejectedPassengersCount ?? '0'),
                            passengers: int.parse(
                              products[index].passengersCount ?? '0',
                            ),
                            id: products[index].id ?? 0,
                          );
                    },
                  ),
                );
          },
        );
  }

  Widget _buildShimmerEffect() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: double.infinity,
        height: 220,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
        ),
      ),
    );
  }
}
