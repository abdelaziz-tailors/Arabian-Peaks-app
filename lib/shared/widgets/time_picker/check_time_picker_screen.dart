import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../localization/language_constrants.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_text.dart';
import '../../../utils/custom_themes.dart';
import '../../component/button/custom_button.dart';
import 'date_time_provider.dart';


class DateTimePickerScreen extends StatelessWidget {
  final TextEditingController checkInController;
  final TextEditingController checkOutController;
  final TextEditingController hoursDifferenceController;

  const DateTimePickerScreen({
    super.key,
    required this.checkInController,
    required this.checkOutController,
    required this.hoursDifferenceController,
  });

  void _showDateTimePicker(BuildContext context, bool isCheckIn) {
    DateTime now = DateTime.now();
    DateTime selectedDateTime = now;
    DateTime minDate = isCheckIn ? now : (Provider.of<DateTimeProvider>(context, listen: false).checkIn ?? now);

    if (!isCheckIn && Provider.of<DateTimeProvider>(context, listen: false).checkOut != null &&
        Provider.of<DateTimeProvider>(context, listen: false).checkOut!.isBefore(minDate)) {
      selectedDateTime = minDate;
    }

    DateTime initialDateTime = isCheckIn
        ? (Provider.of<DateTimeProvider>(context, listen: false).checkIn != null &&
        Provider.of<DateTimeProvider>(context, listen: false).checkIn!.isAfter(now)
        ? Provider.of<DateTimeProvider>(context, listen: false).checkIn!
        : now)
        : (Provider.of<DateTimeProvider>(context, listen: false).checkOut != null &&
        Provider.of<DateTimeProvider>(context, listen: false).checkOut!.isAfter(minDate)
        ? Provider.of<DateTimeProvider>(context, listen: false).checkOut!
        : minDate);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      builder: (context) {
        return Container(
          height: 300,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: CupertinoDatePicker(
                  initialDateTime: initialDateTime,
                  minimumDate: minDate,
                  maximumDate: now.add(const Duration(days: 365)),
                  onDateTimeChanged: (DateTime newDate) {
                    selectedDateTime = newDate;
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CustomButton(
                      title: getTranslated('cancel', context),
                      onTap: () => Navigator.pop(context),
                      textColor: ColorResources.white,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomButton(
                      title: getTranslated('confirm', context),
                      onTap: () {
                        if (isCheckIn) {
                          Provider.of<DateTimeProvider>(context, listen: false).updateCheckIn(selectedDateTime);
                          checkInController.text = DateFormat("yyyy-MM-dd hh:mm a").format(selectedDateTime);
                        } else {
                          if (selectedDateTime.isBefore(Provider.of<DateTimeProvider>(context, listen: false).checkIn!)) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Check-Out cannot be before Check-In")),
                            );
                            return;
                          }
                          Provider.of<DateTimeProvider>(context, listen: false).updateCheckOut(selectedDateTime);
                          checkOutController.text = DateFormat("yyyy-MM-dd hh:mm a").format(selectedDateTime);
                        }
                        Navigator.pop(context);
                      },
                      color: ColorResources.white,
                      textColor: ColorResources.primaryColor2700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DateTimeProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => _showDateTimePicker(context, true),
                    child: _buildDateTimeField(context,'${getTranslated('check_in', context)}', provider.checkIn),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _showDateTimePicker(context, false),
                    child: _buildDateTimeField(context,'${getTranslated('check_out', context)}', provider.checkOut),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoField('${getTranslated('hours', context)}', provider.hoursDifference),
          ],
        );
      },
    );
  }

  Widget _buildDateTimeField(context,String label, DateTime? dateTime) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(label),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color:Colors.black.withOpacity(0.2), // لون الظل
                offset: Offset(0, 4), // x:0 → ما فيه ظل يمين/يسار، y:4 → ظل من الأسفل
                blurRadius: 24,       // نعومة الظل
                spreadRadius: 0,      // مدى انتشار الظل
              ),
            ],
          ),
          child: Row(
            children: [
              Text(
                '${dateTime == null
                    ? getTranslated('select_date', context)
                    : DateFormat('dd-MM-yyyy').format(dateTime)}',
                style: TextStyles()
                    .getTitleStyle()
                    .copyWith(color: dateTime != null ? Colors.black : ColorResources.hintText),
              ),
              const Spacer(),
              SvgPicture.asset('assets/svg/calendar.svg'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(label),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: Offset(0, 4), // ظل من الأسفل
                blurRadius: 24,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Text(
            value,
            style: TextStyles()
                .getTitleStyle()
                .copyWith(color: value != '0' ? Colors.black : ColorResources.hintText),
          ),
        ),
      ],
    );
  }
}
