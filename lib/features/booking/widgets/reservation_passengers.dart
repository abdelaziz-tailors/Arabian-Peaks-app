import 'package:arabian_peaks_app/core/helpers/utils/colors.dart';
import 'package:arabian_peaks_app/core/helpers/utils/custom_themes.dart';
import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/core/shared/component/button/custom_button.dart';
import 'package:arabian_peaks_app/features/booking/domain/models/booking_reservation_details_model.dart';
import 'package:arabian_peaks_app/features/booking/widgets/passengers_item_reservations.dart';
import 'package:arabian_peaks_app/features/passenger/controller/passenger_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReservationPassengers extends StatelessWidget {
  const ReservationPassengers({
    super.key,
    required this.passengers,
    required this.id,
  });
  final List<Passengers> passengers;
  final String id;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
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
              reservationsId: id,
              passenger: passenger,
              onDelete:
                  () => _showDeleteSheet(context, passengerId: passenger.id),
            ),
          ),
        );
      },
    );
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
                context.strings.remove_passenger,
                style: TextStyles().getSupTitleStyle(fontSize: 16),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  context.strings.remove_passenger_confirmation,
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
                        title: context.strings.cancel,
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
                                reservationsId: id,
                              );
                            },
                            title: context.strings.yes_remove,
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
