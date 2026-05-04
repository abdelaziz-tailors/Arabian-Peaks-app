import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/helpers/utils/extensions.dart';
import '../../../../core/helpers/utils/colors.dart';
import '../../../../core/helpers/utils/custom_text.dart';
import '../../../../core/helpers/utils/custom_themes.dart';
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

    final provider = Provider.of<DateTimeProvider>(context, listen: false);

    DateTime minDate = isCheckIn ? now : (provider.checkIn ?? now);

    DateTime initialDateTime =
        isCheckIn
            ? (provider.checkIn != null && provider.checkIn!.isAfter(now)
                ? provider.checkIn!
                : now)
            : (provider.checkOut != null && provider.checkOut!.isAfter(minDate)
                ? provider.checkOut!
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
                      title: context.strings.cancel,
                      onTap: () => Navigator.pop(context),
                      textColor: ColorResources.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomButton(
                      title: context.strings.confirm,
                      onTap: () {
                        final provider = Provider.of<DateTimeProvider>(
                          context,
                          listen: false,
                        );

                        if (isCheckIn) {
                          provider.updateCheckIn(selectedDateTime);
                          checkInController.text = DateFormat(
                            "yyyy-MM-dd hh:mm a",
                          ).format(selectedDateTime);
                        } else {
                          if (selectedDateTime.isBefore(provider.checkIn!)) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  context.strings.check_out_before_check_in,
                                ),
                              ),
                            );
                            return;
                          }

                          provider.updateCheckOut(selectedDateTime);
                          checkOutController.text = DateFormat(
                            "yyyy-MM-dd hh:mm a",
                          ).format(selectedDateTime);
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
                    child: _buildDateTimeField(
                      context,
                      context.strings.check_in,
                      provider.checkIn,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _showDateTimePicker(context, false),
                    child: _buildDateTimeField(
                      context,
                      context.strings.check_out,
                      provider.checkOut,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoField(
              context,
              context.strings.hours,
              provider.hoursDifference,
            ),
          ],
        );
      },
    );
  }

  Widget _buildDateTimeField(
    BuildContext context,
    String label,
    DateTime? dateTime,
  ) {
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
                color: Colors.black.withValues(alpha: 0.1),
                offset: const Offset(0, 4),
                blurRadius: 24,
              ),
            ],
          ),
          child: Row(
            children: [
              Text(
                dateTime == null
                    ? context.strings.select_date
                    : DateFormat('dd-MM-yyyy').format(dateTime),
                style: TextStyles().getTitleStyle().copyWith(
                  color:
                      dateTime != null ? Colors.black : ColorResources.hintText,
                ),
              ),
              const Spacer(),
              SvgPicture.asset('assets/svg/calendar.svg'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoField(BuildContext context, String label, String value) {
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
                color: Colors.black.withValues(alpha: 0.1),
                offset: const Offset(0, 4),
                blurRadius: 24,
              ),
            ],
          ),
          child: Text(
            value,
            style: TextStyles().getTitleStyle().copyWith(
              color: value != '0' ? Colors.black : ColorResources.hintText,
            ),
          ),
        ),
      ],
    );
  }
}
