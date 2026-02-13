import 'package:flutter/material.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../widgets/reserve_form.dart';

class ReserveScreen extends StatelessWidget {
  const ReserveScreen({
    super.key,
    required this.isUpdate,
    required this.id,
    required this.checkIn,
    required this.checkOut,
    required this.hours,
    required this.passengers,
    required this.location,
    required this.port,
    required this.boatName,
    required this.boatId,
    required this.maxPassengersCapacity,
  });
  final String id;
  final String boatId;
  final String checkIn;
  final String checkOut;
  final String hours;
  final String passengers;
  final dynamic location;
  final String port;
  final String boatName;
  final bool isUpdate;
  final int? maxPassengersCapacity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: "${getTranslated('reserve_form', context)}",
      ),
      body: ReserveForm(
        isUpdate: isUpdate,
        id: id,
        boatName: boatName,
        checkIn: checkIn,
        checkOut: checkOut,
        hours: hours,
        passengers: passengers,
        location: location,
        port: port,
        boatId: boatId,
        maxPassengersCapacity: maxPassengersCapacity,
      ),
    );
  }
}
