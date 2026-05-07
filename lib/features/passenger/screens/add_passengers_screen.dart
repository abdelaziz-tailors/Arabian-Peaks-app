import 'package:arabian_peaks_app/core/helpers/utils/extensions.dart';
import 'package:arabian_peaks_app/app/main.dart';
import 'package:arabian_peaks_app/core/helpers/utils/toast_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/helpers/utils/validator.dart';
import '../../../core/shared/component/appbars/custom_app_bar.dart';
import '../../../core/shared/component/button/custom_button.dart';
import '../../../core/shared/component/custom_text.dart';
import '../../../core/shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../core/shared/widgets/arrow_back_widget.dart';
import '../../../core/shared/widgets/id_card/ id_card_device_widget. dart.dart';
import '../../../core/shared/widgets/id_card/custom_id_card_number_field.dart';
import '../../../core/shared/widgets/id_phone_validation_screen.dart';
import '../../../core/helpers/utils/colors.dart';
import '../../../core/helpers/utils/custom_themes.dart';
import '../../../core/helpers/utils/images.dart';
import '../controller/passenger_controller.dart';

class AddPassengerScreen extends StatefulWidget {
  final bool? newPassenger;
  final int passengersCount;
  const AddPassengerScreen({
    super.key,
    this.newPassenger,
    required this.passengersCount,
  });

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
            ToastHelper.showWarning(context.strings.add_passenger_first);
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(
            onBackPress: () {
              Navigator.pop(context);
            },
            showIcon: widget.newPassenger != null ? true : false,
            title: context.strings.add_passenger,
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
                      context.strings.passenger_name,
                      viewModel.nameController,
                      context.strings.enter_passenger_name,
                      TextInputType.name,
                      validator: Validator.validateUsername,
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(
                      context.strings.email_address,
                      viewModel.emailController,
                      context.strings.enter_passenger_email,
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
                      context.strings.expire_date,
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
        Text(context.strings.hi, style: TextStyles().getRegularStyle()),
        const SizedBox(height: 12),
        Text(
          context.strings.required_fields_fill,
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
                      ? '${context.strings.please_enter} $label'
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
        title: context.strings.add_passenger,
        textColor: Colors.white,
        color: ColorResources.primaryColor2700,
        onTap: () {
          if (_formKey.currentState!.validate()) {
            viewmodel.addPassengers(context, widget.passengersCount);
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
                  (context) =>
                      IdCardWidget(appBarTitle: context.strings.add_passenger),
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
                context.strings.id_card,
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
              return '${context.strings.please_select} $label';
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
