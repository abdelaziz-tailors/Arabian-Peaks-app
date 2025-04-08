import 'package:arabian_peaks_app/main.dart';
import 'package:arabian_peaks_app/shared/widgets/arrow_back_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../localization/language_constrants.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../shared/component/custom_text.dart';
import '../../../shared/component/inputs/ new/ customTextFormField. dart.dart';
import '../../../shared/widgets/id_card/ id_card_device_widget. dart.dart';
import '../../../shared/widgets/id_card/custom_id_card_number_field.dart';
import '../../../shared/widgets/id_phone_validation_screen.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';
import '../../../utils/images.dart';
import '../controller/passenger_controller.dart';

class UpdatePassenger extends StatefulWidget {
  final String passengerId ;
  final String name  ;
  final String email ;
  final String phone ;
  final String idNumber ;
  final String exDate ;
  final String idFront ;
  final String idBack ;
  const UpdatePassenger({super.key, required this.passengerId, required this.name, required this.email, required this.phone, required this.idNumber, required this.exDate, required this.idFront, required this.idBack});

  @override
  State<UpdatePassenger> createState() => _UpdatePassengerState();
}

class _UpdatePassengerState extends State<UpdatePassenger> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  @override
  void initState() {
   final viewModel = Provider.of<PassengerController>(context, listen: false) ;
   viewModel.nameController.text = widget.name ;
   viewModel.emailController.text = widget.email ;
   viewModel.phoneController.text = widget.phone ;
   viewModel.nationalIdController.text = widget.idNumber ;
   viewModel.nationalExpiryController.text = widget.exDate ;
   viewModel.idCardFront = widget.idFront ;
   viewModel.idCardBack = widget.idBack ;

   super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewmodel = Provider.of<PassengerController>(context, listen: false);
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(
          showIcon: true,
          title: '${getTranslated('passengers_details', context)}',
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  _buildTextField('${getTranslated('passenger_name', context)}', viewmodel.nameController, '${getTranslated('enter_passenger_name', context)}',TextInputType.name),
                  _buildTextField('${getTranslated('email_address', context)}', viewmodel.emailController, '${getTranslated('enter_passenger_email', context)}',TextInputType.emailAddress),
                  IDPhoneValidationScreen(controller: viewmodel.phoneController,),
                  CustomIdCardNumberField(
                    controller: viewmodel.nationalIdController,
                  ),
                  const SizedBox(height: 12,),
                  _buildDateField('${getTranslated('expire_date', context)}', viewmodel.nationalExpiryController,initialDate: DateTime.parse(widget.exDate)),
                  const SizedBox(height: 12,),

                  _buildIdCardSection(),
                  _buildSubmitButton(viewmodel),

                ],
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
        const SizedBox(height: 12,),
        Text('${getTranslated('hi', context)}', style: TextStyles().getRegularStyle()),
        const SizedBox(height: 12,),
        Text(
          '${getTranslated('required_fields_fill', context)}',
          style: TextStyles().getTitleStyle().copyWith(
              fontSize: 16, fontWeight: FontWeight.w300),
        ),
      ],
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hint,TextInputType? textInputType,{String? Function(String?)? validator}) {
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(label),
          SizedBox(height: 8),
          CustomTextFormFiled(
            borderColor: Colors.white,
            textInputType: textInputType,
            validator: validator?? (value) => value == null || value.isEmpty ? '${getTranslated('please_enter', context)} $label' : null,
            height: 14,
            hintText: hint,
            controller: controller,
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton(PassengerController viewmodel) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 24),
          child: CustomButton(
            loading: context.watch<PassengerController>().passengersLoading,
            title: '${getTranslated('save', context)}',
            textColor: Colors.white,
            color: ColorResources.primaryColor2700,
            onTap: () {
              if (_formKey.currentState!.validate()) {
                viewmodel.updatePassengers(context,passengerId: widget.passengerId);
              }
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 0,),
          child: CustomButton(
            title: '${getTranslated('cancel', context)}',
            textColor: ColorResources.primaryColor2700,
            color: ColorResources.white,
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDateField(String label, TextEditingController controller,{
    DateTime? initialDate
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyles().getSupDescriptionStyle(),
            ),
            Text(
              '*',
              style: TextStyles().getSupDescriptionStyle().copyWith(
                  fontSize: 20, fontWeight: FontWeight.w300, color: Colors.red),
            ),
          ],
        ),
        SizedBox(height: 6),
        Padding(
          padding: EdgeInsetsDirectional.only(end: 16),
          child: CustomTextFormFiled(
            readOnly: true,
            borderColor: Colors.white,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return '${getTranslated('please_select', context)} $label';
              }
              return null;
            },
            height: 14,
            hintText: 'MM/YYYY',
            controller: controller,
            icon: Images.calendar,
            onTap: () => _selectDate(context, controller,initialDate:DateTime.parse(widget.exDate)),
            iconOnTap: () => _selectDate(context, controller,initialDate: DateTime.parse(widget.exDate)),
            iconHeight: 25,
            iconWidth: 25,
            textInputType: TextInputType.number,
          ),
        ),
      ],
    );
  }

  Widget _buildIdCardSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: GestureDetector(
        onTap: () => Get.navigator!.push(
          MaterialPageRoute(
            builder: (context) =>  IdCardWidget(
              idFrontNet: widget.idFront,
              idBackNet: widget.idBack,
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
                padding:  EdgeInsetsDirectional.only(start: 8.0),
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
                child: ArrowBackWidget(icon: 'assets/svg/Icons_arrow.svg', height: 22, width: 22),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, TextEditingController controller, {
    DateTime? initialDate
  }) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      locale: Locale('${prefs?.getString('lang')}'), // تأكد أن `getLang()` تُرجع 'ar' أو 'en'
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: ColorResources.primaryColor2700,
            hintColor: ColorResources.primaryColor2700,
            colorScheme: const ColorScheme.light(primary: ColorResources.primaryColor2700),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: ColorResources.primaryColor2700,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      String formattedDate;
      formattedDate = DateFormat("dd-MM-yyyy", prefs?.getString('lang')).format(pickedDate);
      controller.text = formattedDate;
    }
  }


}