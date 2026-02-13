import 'package:arabian_peaks_app/features/reserve/controller/reserve_controller.dart';
import 'package:arabian_peaks_app/utils/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/custom_text.dart';
import '../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../shared/component/inputs/custom_textfield_widget.dart';
import '../../../shared/widgets/time_picker/check_time_picker_screen.dart';
import '../../../shared/widgets/time_picker/date_time_provider.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';

class ReserveForm extends StatefulWidget {
  final String id;
  final String boatId;
  final String checkIn;
  final String checkOut;
  final String hours;
  final String passengers;
  final String location;
  final String port;
  final String boatName;
  final bool isUpdate;
  final int? maxPassengersCapacity;

  const ReserveForm({
    super.key,
    this.isUpdate = false,
    required this.id,
    required this.boatName,
    required this.checkIn,
    required this.checkOut,
    required this.hours,
    required this.passengers,
    required this.location,
    required this.port,
    required this.boatId,
    required this.maxPassengersCapacity,
  });

  @override
  State<ReserveForm> createState() => _ReserveFormState();
}

class _ReserveFormState extends State<ReserveForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final viewModel = Provider.of<ReserveController>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final datePicker = Provider.of<DateTimeProvider>(context, listen: false);

      if (!widget.isUpdate) {
        datePicker.checkIn = null;
        datePicker.checkOut = null;
        datePicker.hoursDifference = '0';
        viewModel.selectedCountry = null;
      } else {
        datePicker.checkIn = DateTime.parse(widget.checkIn);
        datePicker.checkOut = DateTime.parse(widget.checkOut);
        datePicker.hoursDifference = widget.hours;
        viewModel.selectedCountry = widget.location;
      }
    });

    viewModel.fetchRegions(boatId: widget.boatId);
    _setTextControllers(viewModel);
  }

  void _setTextControllers(ReserveController viewModel) {
    viewModel.boatNameController.text = widget.boatName;
    viewModel.startTimeController.text = widget.checkIn;
    viewModel.endTimeController.text = widget.checkOut;
    viewModel.locationController.text = widget.location;
    viewModel.portController.text = widget.port;
    viewModel.hoursController.text = widget.hours;
    viewModel.passengersCountController.text = widget.passengers;
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ReserveController>(context, listen: false);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Form(
        key: _formKey,
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            const SizedBox(height: 12),
            Text(
              '${getTranslated('hi', context)}',
              style: TextStyles().getRegularStyle(),
            ),
            const SizedBox(height: 12),
            Text(
              '${getTranslated('required_fields_fill', context)}',
              style: TextStyles().getTitleStyle().copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 12),
            _buildTitle('${getTranslated('boat_name', context)}'),
            const SizedBox(height: 8),
            _buildTextField(
              widget.boatName,
              readOnly: true,
              controller: viewModel.boatNameController,
              validator: _validateRequiredField,
            ),
            const SizedBox(height: 12),
            DateTimePickerScreen(
              checkInController: viewModel.startTimeController,
              checkOutController: viewModel.endTimeController,
              hoursDifferenceController: viewModel.hoursController,
            ),
            const SizedBox(height: 12),
            _buildTitle('${getTranslated('passengers', context)}'),
            const SizedBox(height: 8),
            _buildTextField(
              '${getTranslated('enter_passengers', context)}',
              controller: viewModel.passengersCountController,
              keyboardType: TextInputType.number,
              validator:
                  (v) => _validateNumberField(v, widget.maxPassengersCapacity),
              formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
            ),
            const SizedBox(height: 12),
            _buildTitle('${getTranslated('location', context)}'),
            const SizedBox(height: 8),
            CustomTextFieldWidget(
              hintText: '${getTranslated('location', context)}',
              controller: viewModel.locationController,
              borderColor: Colors.transparent,
              readOnly: true,
              validator: _validateRequiredField,
              onTap: () {
                _showCountryPicker(context, viewModel);
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => RegionsScreen(
                //       controller: viewModel.locationController,
                //       regionsId: viewModel.locationIdController,
                //     ),
                //   ),
                // );
              },
            ),
            const SizedBox(height: 12),
            _buildTitle('${getTranslated('port', context)}'),
            const SizedBox(height: 8),
            _buildTextField(
              '${getTranslated('port', context)}',
              readOnly: true,
              controller: viewModel.portController,
              validator: _validateRequiredField,
            ),
            const SizedBox(height: 24),
            _buildSubmitButton(viewModel),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Row(
      children: [
        CustomText(title),
        const Text('*', style: TextStyle(color: Colors.red)),
      ],
    );
  }

  Widget _buildTextField(
    String hint, {
    TextEditingController? controller,
    bool readOnly = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    List<TextInputFormatter>? formatters,
  }) {
    return CustomTextFormFiled(
      borderColor: Colors.white,
      readOnly: readOnly,
      hintText: hint,
      controller: controller,
      textInputType: keyboardType,
      validator: validator,
      formatter: formatters,
    );
  }

  Widget _buildSubmitButton(ReserveController viewModel) {
    return CustomButton(
      loading: context.watch<ReserveController>().reserveLoading,
      loadColor: Colors.white,
      title: '${getTranslated('continue', context)}',
      textColor: Colors.white,
      color: ColorResources.primaryColor2700,
      onTap: () {
        if (_formKey.currentState!.validate()) {
          widget.isUpdate
              ? viewModel.updateReservation(
                context,
                reservationId: widget.id,
                boatId: widget.boatId,
              )
              : viewModel.createReservation(context, boatId: widget.boatId);
        } else {
          FlutterToast.showToast(
            '${getTranslated('required_fields_fill', context)}',
            type: ToastType.warning,
          );
        }
      },
    );
  }

  String? _validateRequiredField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '${getTranslated('this_field_is_required', context)}';
    }
    return null;
  }

  String? _validateNumberField(String? value, int? maxValue) {
    if (value == null || value.trim().isEmpty) {
      return '${getTranslated('this_field_is_required', context)}';
    }
    if (int.tryParse(value) == null || int.parse(value) <= 0) {
      return '${getTranslated('valid_number', context)}';
    }
    if (maxValue != null && int.parse(value.trim()) > maxValue) {
      return '${getTranslated('boat_capacity_is', context)} $maxValue ${getTranslated('passengers', context)}';
    }
    return null;
  }
}

void _showCountryPicker(
  BuildContext context,
  ReserveController controller,
) async {
  final model = controller.regionsModel?.data;

  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: ColorResources.grayLight,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return DraggableScrollableSheet(
        minChildSize: 0.3,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: ColorResources.primaryColor2700,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "${getTranslated('select_location', context)}",
                  style: TextStyles().getRegularStyle(),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child:
                      model != null
                          ? ListView.builder(
                            controller: scrollController,
                            itemCount: model.length,
                            itemBuilder: (context, index) {
                              var country = model[index];
                              return GestureDetector(
                                onTap: () {
                                  controller.selectedCountry = country.title;
                                  controller.locationController.text =
                                      '${country.title}';
                                  controller.locationIdController.text =
                                      '${country.id}';
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 6,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color:
                                        controller.selectedCountry ==
                                                country.title
                                            ? ColorResources.primaryColor2700
                                            : Colors.white,
                                  ),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/svg/LocationIcon.svg',
                                        colorFilter: ColorFilter.mode(
                                          controller.selectedCountry ==
                                                  country.title
                                              ? Colors.white
                                              : ColorResources.primaryColor2700,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Flexible(
                                        child: Text(
                                          country.title ?? '',
                                          style: TextStyles()
                                              .getTitleStyle()
                                              .copyWith(
                                                color:
                                                    controller.selectedCountry ==
                                                            country.title
                                                        ? Colors.white
                                                        : ColorResources
                                                            .primaryColor2700,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          )
                          : const SizedBox(width: double.infinity),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
