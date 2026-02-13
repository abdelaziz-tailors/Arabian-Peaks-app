import 'package:arabian_peaks_app/main.dart';
import 'package:arabian_peaks_app/utils/toast_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../helpers/validator.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/custom_text.dart';
import '../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../shared/widgets/arrow_back_widget.dart';
import '../../../shared/widgets/id_card/ id_card_device_widget. dart.dart';
import '../../../shared/widgets/id_card/custom_id_card_number_field.dart';
import '../../../shared/widgets/id_phone_validation_screen.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';
import '../../../utils/images.dart';
import '../controller/passenger_controller.dart';

class AddPassengerScreen extends StatefulWidget {
  final bool? newPassenger;
  const AddPassengerScreen({super.key, this.newPassenger});

  @override
  State<AddPassengerScreen> createState() => _AddPassengerScreenState();
}

class _AddPassengerScreenState extends State<AddPassengerScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController checkInController = TextEditingController();
  final TextEditingController checkOutController = TextEditingController();
  @override
  void initState() {
    final viewModel = Provider.of<PassengerController>(context, listen: false);
    viewModel.nameController.clear();
    viewModel.emailController.clear();
    viewModel.phoneController.clear();
    viewModel.nationalIdController.clear();
    viewModel.nationalExpiryController.clear();
    viewModel.idCardFront = null;
    viewModel.idCardBack = null;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<PassengerController>(context, listen: false);
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: PopScope(
        canPop: widget.newPassenger != null,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop) {
            ToastHelper.showWarning(
              getTranslated('add_passenger_first', context) ?? '',
            );
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(
            onBackPress: () {
              Navigator.pop(context);
            },
            showIcon: widget.newPassenger != null ? true : false,
            title: '${getTranslated('add_passenger', context)}',
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 16),
                    _buildTextField(
                      '${getTranslated('passenger_name', context)}',
                      viewModel.nameController,
                      '${getTranslated('enter_passenger_name', context)}',
                      TextInputType.name,
                      validator: Validator.validateUsername,
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(
                      '${getTranslated('email_address', context)}',
                      viewModel.emailController,
                      '${getTranslated('enter_passenger_email', context)}',
                      TextInputType.emailAddress,
                      validator: Validator.validateEmail,
                    ),
                    IDPhoneValidationScreen(
                      controller: viewModel.phoneController,
                    ),
                    CustomIdCardNumberField(
                      controller: viewModel.nationalIdController,
                    ),
                    const SizedBox(height: 12),

                    _buildDateField(
                      '${getTranslated('expire_date', context)}',
                      viewModel.nationalExpiryController,
                    ),
                    const SizedBox(height: 12),
                    _buildIdCardSection(),
                    _buildSubmitButton(viewModel),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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
      ],
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    String hint,
    TextInputType? textInputType, {
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(label),
        SizedBox(height: 8),
        CustomTextFormFiled(
          borderColor: Colors.white,
          textInputType: textInputType,
          validator:
              validator ??
              (value) =>
                  value == null || value.isEmpty
                      ? '${getTranslated('please_enter', context)} $label'
                      : null,
          height: 14,
          hintText: hint,
          controller: controller,
        ),
      ],
    );
  }

  Widget _buildSubmitButton(PassengerController viewmodel) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 24),
      child: CustomButton(
        loading: context.watch<PassengerController>().passengersLoading,
        title: '${getTranslated('add_passenger', context)}',
        textColor: Colors.white,
        color: ColorResources.primaryColor2700,
        onTap: () {
          if (_formKey.currentState!.validate()) {
            viewmodel.addPassengers(context);
          }
        },
      ),
    );
  }

  Widget _buildIdCardSection() {
    return GestureDetector(
      onTap:
          () => Get.navigator!.push(
            MaterialPageRoute(
              builder:
                  (context) => IdCardWidget(
                    appBarTitle: '${getTranslated('add_passenger', context)}',
                  ),
            ),
          ),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color(0xffE3F0FB),
        ),
        child: Row(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(start: 8.0),
              child: Text(
                '${getTranslated('id_card', context)}',
                style: TextStyles().getSupTitleStyle(fontSize: 16),
              ),
            ),
            const Spacer(),
            Container(
              margin: EdgeInsetsDirectional.only(end: 8),
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
              child: ArrowBackWidget(
                icon: 'assets/svg/Icons_arrow.svg',
                height: 22,
                width: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyles().getSupDescriptionStyle().copyWith(
                color: ColorResources.black950,
              ),
            ),
            Text(
              '*',
              style: TextStyles().getSupDescriptionStyle().copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w300,
                color: Colors.red,
              ),
            ),
          ],
        ),
        SizedBox(height: 6),
        CustomTextFormFiled(
          readOnly: true,
          borderColor: Colors.white,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return '${getTranslated('please_select', context)} $label';
            }
            return null;
          },
          height: 14,
          hintText: 'YYYY-MM-DD', // تحديث التلميح ليعكس التنسيق الصحيح
          controller: controller,
          icon: Images.calendar, // تأكد من أن Images.calendar محدد بشكل صحيح
          onTap: () => _selectDate(context, controller),
          iconOnTap: () => _selectDate(context, controller),
          iconHeight: 25,
          iconWidth: 25,
          textInputType: TextInputType.datetime, // تغيير إلى datetime للتوافق
        ),
      ],
    );
  }

  Future<void> _selectDate(
    BuildContext context,
    TextEditingController controller,
  ) async {
    DateTime currentDate = DateTime.now();
    DateTime firstDate = DateTime.now();
    DateTime lastDate = DateTime(
      currentDate.year + 50,
    ); // الحد الأقصى: بعد 50 سنة

    // محاولة تحويل التاريخ الموجود في controller إلى DateTime
    DateTime initialDate = currentDate;
    if (controller.text.isNotEmpty) {
      try {
        final parts = controller.text.split('-');
        if (parts.length == 3) {
          int year = int.parse(parts[0]);
          int month = int.parse(parts[1]);
          int day = int.parse(parts[2]);
          initialDate = DateTime(year, month, day);
          // التأكد من أن التاريخ ضمن النطاق المسموح
          if (initialDate.isBefore(firstDate) ||
              initialDate.isAfter(lastDate)) {
            initialDate = currentDate;
          }
        }
      } catch (e) {
        // إذا فشل التحويل، استخدم التاريخ الحالي
        initialDate = currentDate;
      }
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: ColorResources.primaryColor700,
            hintColor: ColorResources.primaryColor700,
            colorScheme: const ColorScheme.light(
              primary: ColorResources.primaryColor700,
            ),
            buttonTheme: const ButtonThemeData(
              textTheme: ButtonTextTheme.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      // تحويل التاريخ إلى التنسيق المطلوب (YYYY-MM-DD)
      String formattedDate =
          '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      controller.text = formattedDate;
    }
  }
}
