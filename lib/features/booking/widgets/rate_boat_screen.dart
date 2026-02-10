import 'package:arabian_peaks_app/features/booking/widgets/booking_item.dart';
import 'package:arabian_peaks_app/shared/component/button/custom_button.dart';
import 'package:arabian_peaks_app/shared/component/inputs/%20new/%20customTextFormField.%20dart.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:arabian_peaks_app/utils/custom_themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../controller/booking_controller.dart';
import '../domain/models/booking_reservation_details_model.dart';

class RatingBoatScreen extends StatefulWidget {
  const RatingBoatScreen({super.key, this.data});
  final BookingReservationDetails? data;
  @override
  State<RatingBoatScreen> createState() => _RatingBoatScreenState();
}

class _RatingBoatScreenState extends State<RatingBoatScreen> {
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    Provider.of<BookingController>(context, listen: false).selectedRating =
        double.tryParse('${widget.data?.boat?.rating ?? 0}')?.toInt() ?? 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        title: "${getTranslated('rate_boat', context)}",
      ),
      body: Consumer<BookingController>(
        builder: (context, viewModel, child) {
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  BookingItem(
                    image: widget.data?.boat?.photos?[0] ?? '',
                    id: widget.data?.id ?? 0,
                    status: widget.data?.status ?? '',
                    title: widget.data?.boat?.name ?? '',
                    passengers: int.parse(widget.data?.passengersCount ?? '0'),
                    startDate: widget.data?.startTime ?? '',
                    endDate: widget.data?.endTime ?? '',
                    location:
                        '${widget.data?.boat?.locations?[0].title ?? ''} - ${widget.data?.boat?.port?.name ?? ''}',
                    acceptedPassengersCount: int.parse(
                      widget.data?.acceptedPassengersCount ?? '0',
                    ),
                    rejectedPassengersCount: int.parse(
                      widget.data?.rejectedPassengersCount ?? '0',
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 52.0),
                    child: Center(child: Divider(color: Colors.grey.shade300)),
                  ),
                  Text(
                    '${getTranslated('trip_feedback', context)}',
                    style: TextStyles().getSupTitleStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return GestureDetector(
                        onTap: () => viewModel.setRating(index + 1),
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(end: 16.0),
                          child: SvgPicture.asset(
                            index < viewModel.selectedRating
                                ? 'assets/svg/star.svg'
                                : 'assets/svg/star-2.svg',
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 52.0),
                    child: Center(child: Divider(color: Colors.grey.shade300)),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: CustomTextFormFiled(
                      controller: viewModel.reviewController,
                      borderColor: Colors.transparent,
                      hintText: '${getTranslated('write_comment', context)}',
                      maxLines: 6,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            textColor: ColorResources.primaryColor2700,
                            title: '${getTranslated('cancel', context)}',
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 2,
                          child: CustomButton(
                            loading:
                                context.watch<BookingController>().isLoading,
                            loadColor: Colors.white,
                            onTap: () {
                              if (_formKey.currentState!.validate()) {
                                viewModel.rateBoat(
                                  context,
                                  id: widget.data?.boat?.id ?? 0,
                                );
                              }
                            },
                            textColor: Colors.white,
                            color: ColorResources.primaryColor2700,
                            title: '${getTranslated('submit', context)}',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
